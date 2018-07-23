From: "Yannik Sander" <me@ysndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] replace solaar stable package with master branch due to outdated release
Date: Mon, 23 Jul 2018 00:37:01 +0000
Message-ID: <43991.patch.f2e2bbd05a42@nixpkgs.nixlore.dev>
In-Reply-To: <43991@nixpkgs.nixlore.dev>
References: <43991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43991/commits/f2e2bbd05a4208bd476badced6f6fd525b0dba01
X-GitHub-Login: ysndr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/solaar-unstable/default.nix          | 42 -------------------
 pkgs/applications/misc/solaar/default.nix     | 16 +++----
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 9 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/misc/solaar-unstable/default.nix

diff --git a/pkgs/applications/misc/solaar-unstable/default.nix b/pkgs/applications/misc/solaar-unstable/default.nix
deleted file mode 100644
index 1251d195923f..000000000000
--- a/pkgs/applications/misc/solaar-unstable/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{fetchFromGitHub, stdenv, gtk3, python34Packages, gobjectIntrospection}:
-python34Packages.buildPythonApplication rec {
-  name = "solaar-unstable-${version}";
-  version = "2018-02-02";
-  namePrefix = "";
-  src = fetchFromGitHub {
-    owner = "pwr";
-    repo = "Solaar";
-    rev = "master";
-    sha256 = "0zy5vmjzdybnjf0mpp8rny11sc43gmm8172svsm9s51h7x0v83y3";
-  };
-
-  propagatedBuildInputs = [python34Packages.pygobject3 python34Packages.pyudev gobjectIntrospection gtk3];
-  postInstall = ''
-    wrapProgram "$out/bin/solaar" \
-      --prefix PYTHONPATH : "$PYTHONPATH" \
-      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH"
-    wrapProgram "$out/bin/solaar-cli" \
-      --prefix PYTHONPATH : "$PYTHONPATH" \
-      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH"
-  '';
-
-  enableParallelBuilding = true;
-  meta = with stdenv.lib; {
-    description = "Linux devices manager for the Logitech Unifying Receiver";
-    longDescription = ''
-      Solaar is a Linux device manager for Logitech’s Unifying Receiver
-      peripherals. It is able to pair/unpair devices to the receiver, and for
-      most devices read battery status.
-
-      It comes in two flavors, command-line and GUI. Both are able to list the
-      devices paired to a Unifying Receiver, show detailed info for each
-      device, and also pair/unpair supported devices with the receiver.
-
-      To be able to use it, make sure you have access to /dev/hidraw* files.
-    '';
-    license = licenses.gpl2;
-    homepage = https://pwr.github.io/Solaar/;
-    platforms = platforms.linux;
-    maintainers = [maintainers.spinus maintainers.ysndr];
-  };
-}
diff --git a/pkgs/applications/misc/solaar/default.nix b/pkgs/applications/misc/solaar/default.nix
index 55153d25cf98..afe944e868e7 100644
--- a/pkgs/applications/misc/solaar/default.nix
+++ b/pkgs/applications/misc/solaar/default.nix
@@ -1,11 +1,13 @@
-{fetchurl, stdenv, gtk3, python34Packages, gobjectIntrospection}:
+{fetchFromGitHub, stdenv, gtk3, python34Packages, gobjectIntrospection}:
 python34Packages.buildPythonApplication rec {
-  name = "solaar-${version}";
-  version = "0.9.2";
+  name = "solaar-unstable-${version}";
+  version = "2018-02-02";
   namePrefix = "";
-  src = fetchurl {
-    sha256 = "0954grz2adggfzcj4df4mpr4d7qyl7w8rb4j2s0f9ymawl92i05j";
-    url = "https://github.com/pwr/Solaar/archive/${version}.tar.gz";
+  src = fetchFromGitHub {
+    owner = "pwr";
+    repo = "Solaar";
+    rev = "59b7285fdfc875119f0c92cfd5f5909e8a8e578c";
+    sha256 = "0zy5vmjzdybnjf0mpp8rny11sc43gmm8172svsm9s51h7x0v83y3";
   };
 
   propagatedBuildInputs = [python34Packages.pygobject3 python34Packages.pyudev gobjectIntrospection gtk3];
@@ -35,6 +37,6 @@ python34Packages.buildPythonApplication rec {
     license = licenses.gpl2;
     homepage = https://pwr.github.io/Solaar/;
     platforms = platforms.linux;
-    maintainers = [maintainers.spinus];
+    maintainers = [maintainers.spinus maintainers.ysndr];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5089ab89c525..a4f9398dbb7b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5252,8 +5252,6 @@ with pkgs;
 
   solaar = callPackage ../applications/misc/solaar {};
 
-  solaar-unstable = callPackage ../applications/misc/solaar-unstable {};
-
   sourceHighlight = callPackage ../tools/text/source-highlight { };
 
   spaceFM = callPackage ../applications/misc/spacefm { };
