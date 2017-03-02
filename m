From: "Gregor Kleen" <gkleen@yggdrasil.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Switch to buildPythonPackage
Date: Thu, 02 Mar 2017 13:39:57 +0000
Message-ID: <23389.patch.b4551cbb53d9@nixpkgs.nixlore.dev>
In-Reply-To: <23389@nixpkgs.nixlore.dev>
References: <23389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23389/commits/b4551cbb53d9f3e316764d249467736e9d2e71f7
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/nitpick/default.nix    | 22 +++++++------------
 pkgs/top-level/all-packages.nix               |  5 -----
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 10 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/version-management/nitpick/default.nix b/pkgs/applications/version-management/nitpick/default.nix
index 7c65a73ef798..ce130233b733 100644
--- a/pkgs/applications/version-management/nitpick/default.nix
+++ b/pkgs/applications/version-management/nitpick/default.nix
@@ -1,22 +1,22 @@
 { fetchFromGitHub
-, python
-, wrapPython
+, buildPythonPackage
 , stdenv
 }:
 
-stdenv.mkDerivation rec {
-  name = "nitpick-${version}";
+buildPythonPackage rec {
+  pname = "nitpick";
   version = "1.1";
+  name = "${pname}-${version}";
+
+  format = "other";
+  
   src = fetchFromGitHub {
     owner = "travisb-ca";
-    repo = "nitpick";
+    repo = pname;
     rev = version;
     sha256 = "11gn6nc6ypwivy20bx1r0rm2giblwx6jv485zk875a9pdbcwbrf6";
   };
 
-  buildInputs = [ python ];
-  nativeBuildInputs = [ wrapPython ];
-
   installPhase = ''
     mkdir -p $out/share/src
     install -m 755 -t $out/share/src nitpick.py
@@ -25,12 +25,6 @@ stdenv.mkDerivation rec {
     ln -s $out/share/src/nitpick.py $out/bin/nitpick
   '';
 
-  postFixup = ''
-    buildPythonPath "$out"
-
-    patchPythonScript "$out/share/src/nitpick.py"
-  '';
-
   meta = {
     description = "A distributed issue tracker";
     longDescription = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99479137fa9e..f5230fd82907 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14475,11 +14475,6 @@ with pkgs;
 
   ympd = callPackage ../applications/audio/ympd { };
 
-  nitpick = callPackage ../applications/version-management/nitpick {
-    python = python27;
-    inherit (python27Packages) wrapPython;
-  };
-
   nload = callPackage ../applications/networking/nload { };
 
   normalize = callPackage ../applications/audio/normalize { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3a92359cb9ab..0d148f755440 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -32105,6 +32105,8 @@ EOF
 
   snakeviz = callPackage ../development/python-modules/snakeviz { };
 
+  nitpick = callPackage ../applications/version-management/nitpick { };
+
 });
 
 in fix' (extends overrides packages)
