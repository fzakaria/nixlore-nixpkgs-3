From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.knowit: 0.8.0 -> 0.8.2
Date: Sat, 19 Dec 2026 11:39:01 +0000
Message-ID: <604614.patch.8611f57b4bac@nixpkgs.nixlore.dev>
In-Reply-To: <604614@nixpkgs.nixlore.dev>
References: <604614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604614/commits/8611f57b4bac12e5ab95abb0004ea8e7327b1e3a
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/knowit/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/knowit/default.nix b/pkgs/development/python-modules/knowit/default.nix
index aed79e0ef53a..bb0275676c09 100644
--- a/pkgs/development/python-modules/knowit/default.nix
+++ b/pkgs/development/python-modules/knowit/default.nix
@@ -19,20 +19,21 @@
   pytestCheckHook,
   ffmpeg,
   mediainfo,
+  libmediainfo,
   mkvtoolnix,
   requests,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "knowit";
-  version = "0.8.0";
+  version = "0.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ratoaq2";
     repo = "knowit";
     tag = finalAttrs.version;
-    hash = "sha256-xqm/N6XW6ujSuOADHb9rsU5ZyAfPmC2ztwDvm5/apEo=";
+    hash = "sha256-fWPW+zGSXzpT7/lz15AQje73FiDgDUstVhVoEnHQGU4=";
   };
 
   matroska_test_zip = fetchzip {
@@ -44,6 +45,15 @@ buildPythonPackage (finalAttrs: {
   postPatch = ''
     mkdir -p tests/data/videos
     cp ${finalAttrs.matroska_test_zip}/*.mkv tests/data/videos/
+
+    # Patch mediainfo provider to look for mediainfo lib in the correct path
+    substituteInPlace knowit/providers/mediainfo.py \
+      --replace-fail \
+        "'unix': ('/usr/local/mediainfo/lib', '/usr/local/mediainfo/bin', '__PATH__')," \
+        "'unix': ('${libmediainfo}/lib', '__PATH__')," \
+      --replace-fail \
+        "'macos': ('__PATH__',)," \
+        "'macos': ('${libmediainfo}/lib', '__PATH__'),"
   '';
 
   build-system = [ hatchling ];
