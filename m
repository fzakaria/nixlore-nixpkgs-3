From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pymediainfo: 7.0.1 -> 8.0.0
Date: Sat, 19 Dec 2026 11:39:00 +0000
Message-ID: <604614.patch.16e106b54e9a@nixpkgs.nixlore.dev>
In-Reply-To: <604614@nixpkgs.nixlore.dev>
References: <604614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604614/commits/16e106b54e9a89caf58618367bdec6a10b66ce0f
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymediainfo/default.nix           | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pymediainfo/default.nix b/pkgs/development/python-modules/pymediainfo/default.nix
index a329040dd7f6..2a9036fcc8f8 100644
--- a/pkgs/development/python-modules/pymediainfo/default.nix
+++ b/pkgs/development/python-modules/pymediainfo/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymediainfo";
-  version = "7.0.1";
+  version = "8.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sbraz";
     repo = "pymediainfo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DWw/UUXP8DsaulNX1SrKUEptMR52q1QJRf5xlSP2heg=";
+    hash = "sha256-LSxYDUmQXhWbHPjhdnv9IH3A7w0RjjeGMe2iVYeugRU=";
   };
 
   postPatch = ''
@@ -37,11 +37,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
-    # Disabled upstream due to bug in MediaInfo 26.10
-    # See: https://github.com/sbraz/pymediainfo/blob/master/tests/test_pymediainfo.py#L236
-    # See: https://github.com/MediaArea/MediaInfoLib/pull/2744
-    # TODO: Remove this once MediaInfo 26.10 is no longer used in Nixpkgs
-    "test_parse_cover_data"
+    # Path to mediainfo library is patched in such a way that tests break
+    "test_get_library_path"
+    "test_library_file_keywords"
   ]
   ++ lib.optionals stdenv.buildPlatform.isDarwin [
     # Cannot open a socket on darwin
