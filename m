From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] sabnzbd: align runtime dependencies with upstream
Date: Fri, 27 Nov 2026 19:39:19 +0000
Message-ID: <594319.patch.0e6a6a2af2a9@nixpkgs.nixlore.dev>
In-Reply-To: <594319@nixpkgs.nixlore.dev>
References: <594319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594319/commits/0e6a6a2af2a996ab75c2db4e93aab02f517b6e29
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sabnzbd/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index 3c1f7aa6ada0..7e7706e92729 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   fetchPypi,
   python3Packages,
-  unzip,
   unrar,
   _7zz,
   util-linux,
@@ -19,7 +18,6 @@ let
   path = lib.makeBinPath [
     coreutils
     unrar
-    unzip
     _7zz
     util-linux
   ];
@@ -42,7 +40,9 @@ python3Packages.buildPythonApplication rec {
   dependencies = with python3Packages; [
     apprise
     babelfish
+    certifi
     cffi
+    charset-normalizer
     configobj
     cryptography
     ct3
@@ -53,6 +53,7 @@ python3Packages.buildPythonApplication rec {
     itsdangerous
     more-itertools
     notify2
+    paho-mqtt
     puremagic
     pycparser
     pysocks
@@ -60,6 +61,7 @@ python3Packages.buildPythonApplication rec {
     python-multipart
     rarfile
     rebulk
+    requests
     # sabnzbd requires a specific version of sabctools
     (sabctools.overridePythonAttrs (_: {
       version = sabctoolsVersion;
