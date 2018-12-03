From: "Michael Fellinger" <michael.fellinger@xing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.gateone: use tornado_4, rename to gateone
Date: Mon, 03 Dec 2018 09:18:38 +0000
Message-ID: <51435.patch.75b5e7df0f93@nixpkgs.nixlore.dev>
In-Reply-To: <51435@nixpkgs.nixlore.dev>
References: <51435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51435/commits/75b5e7df0f9389126c2790ce41d1b6985ed1b1be
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also use `buildPythonApplication`.
---
 nixos/modules/services/networking/gateone.nix |  3 +-
 pkgs/applications/misc/gateone/default.nix    | 41 +++++++++++++++++++
 .../python-modules/gateone/default.nix        | 35 ----------------
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 -
 5 files changed, 44 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/applications/misc/gateone/default.nix
 delete mode 100644 pkgs/development/python-modules/gateone/default.nix

diff --git a/nixos/modules/services/networking/gateone.nix b/nixos/modules/services/networking/gateone.nix
index 4456a95402ed..d7809ce097d9 100644
--- a/nixos/modules/services/networking/gateone.nix
+++ b/nixos/modules/services/networking/gateone.nix
@@ -20,8 +20,7 @@ options = {
     };
 };
 config = mkIf cfg.enable {
-  environment.systemPackages = with pkgs.pythonPackages; [
-    gateone pkgs.openssh pkgs.procps pkgs.coreutils pkgs.cacert];
+  environment.systemPackages = with pkgs; [ gateone openssh procps coreutils cacert];
 
   users.users.gateone = {
     description = "GateOne privilege separation user";
diff --git a/pkgs/applications/misc/gateone/default.nix b/pkgs/applications/misc/gateone/default.nix
new file mode 100644
index 000000000000..801524209796
--- /dev/null
+++ b/pkgs/applications/misc/gateone/default.nix
@@ -0,0 +1,41 @@
+{ stdenv
+, fetchFromGitHub
+, python
+, cacert
+, openssh
+, openssl
+}:
+
+python.pkgs.buildPythonApplication rec {
+  pname = "gateone";
+  version = "1.2-0d57c3";
+
+  disabled = python.pkgs.isPy3k;
+
+  src = fetchFromGitHub {
+    rev = "1d0e8037fbfb7c270f3710ce24154e24b7031bea";
+    owner= "liftoff";
+    repo = "GateOne";
+    sha256 = "1ghrawlqwv7wnck6alqpbwy9mpv0y21cw2jirrvsxaracmvgk6vv";
+  };
+
+  propagatedBuildInputs = [
+    cacert
+    openssh
+    openssl
+    python.pkgs.futures
+    python.pkgs.html5lib
+    python.pkgs.tornado_4
+  ];
+
+  postInstall=''
+    cp -R "$out/gateone/"* $out/${python.sitePackages}/gateone
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://liftoffsoftware.com/;
+    description = "GateOne is a web-based terminal emulator and SSH client";
+    maintainers = with maintainers; [ tomberek ];
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/development/python-modules/gateone/default.nix b/pkgs/development/python-modules/gateone/default.nix
deleted file mode 100644
index 136c089ee4b6..000000000000
--- a/pkgs/development/python-modules/gateone/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ stdenv
-, buildPythonPackage
-, fetchFromGitHub
-, tornado
-, futures
-, html5lib
-, pkgs
-, isPy3k
-}:
-
-buildPythonPackage rec {
-  name = "gateone-1.2-0d57c3";
-  disabled = isPy3k;
-
-  src = pkgs.fetchFromGitHub {
-    rev = "1d0e8037fbfb7c270f3710ce24154e24b7031bea";
-    owner= "liftoff";
-    repo = "GateOne";
-    sha256 = "1ghrawlqwv7wnck6alqpbwy9mpv0y21cw2jirrvsxaracmvgk6vv";
-  };
-
-  propagatedBuildInputs = [tornado futures html5lib pkgs.openssl pkgs.cacert pkgs.openssh];
-
-  postInstall=''
-    cp -R "$out/gateone/"* $out/lib/python2.7/site-packages/gateone
-  '';
-
-  meta = with stdenv.lib; {
-    homepage = https://liftoffsoftware.com/;
-    description = "GateOne is a web-based terminal emulator and SSH client";
-    maintainers = with maintainers; [ tomberek ];
-    license = licenses.gpl3;
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 333373f06057..b0aa8519e8ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2790,6 +2790,8 @@ with pkgs;
 
   uni2ascii = callPackage ../tools/text/uni2ascii { };
 
+  gateone = callPackage ../applications/misc/gateone { };
+
   galculator = callPackage ../applications/misc/galculator {
     gtk = gtk3;
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d34c61d4b8c..c079f823dbe8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1688,8 +1688,6 @@ in {
 
   functools32 = callPackage ../development/python-modules/functools32 { };
 
-  gateone = callPackage ../development/python-modules/gateone { };
-
   gcutil = callPackage ../development/python-modules/gcutil { };
 
   GeoIP = callPackage ../development/python-modules/GeoIP { };
