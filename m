From: "Ryan Bernstein" <ryanbernstein1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] drip: init at 0.2.4
Date: Mon, 27 Nov 2017 19:01:14 +0000
Message-ID: <32120.patch.2361fd8cf67c@nixpkgs.nixlore.dev>
In-Reply-To: <32120@nixpkgs.nixlore.dev>
References: <32120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32120/commits/2361fd8cf67c2511af9f756ba653fe117d923fa0
X-GitHub-Login: rybern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/drip/default.nix | 36 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/tools/drip/default.nix

diff --git a/pkgs/development/tools/drip/default.nix b/pkgs/development/tools/drip/default.nix
new file mode 100644
index 000000000000..a62fa0429814
--- /dev/null
+++ b/pkgs/development/tools/drip/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchFromGitHub, gcc, jdk, which }:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "drip";
+  version = "0.2.4";
+
+  src = fetchFromGitHub {
+    repo = pname;
+    owner = "flatland";
+    rev = version;
+    sha256 = "1zl62wdwfak6z725asq5lcqb506la1aavj7ag78lvp155wyh8aq1";
+   #fetchSubmodules = true;
+  };
+
+  buildInputs = [ gcc jdk which ];
+ 
+  patchPhase = ''
+    mkdir $out
+    cp ./* $out -r
+  '';
+
+  buildPhase = ''
+    $out/bin/drip version
+  '';
+
+  phases = [ "unpackPhase" "patchPhase" "buildPhase" ];
+
+  meta = with stdenv.lib; {
+    description = "a launcher for the Java Virtual Machine intended to be a drop-in replacement for the java command, only faster";
+    license = licenses.epl;
+    homepage = https://github.com/flatland/drip;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.rybern ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3051f6826963..79accc142f15 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7238,6 +7238,8 @@ with pkgs;
 
   drake = callPackage ../development/tools/build-managers/drake { };
 
+  drip = callPackage ../development/tools/drip { };
+
   drush = callPackage ../development/tools/misc/drush { };
 
   editorconfig-core-c = callPackage ../development/tools/misc/editorconfig-core-c { };
