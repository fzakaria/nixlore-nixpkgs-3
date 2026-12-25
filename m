From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gspread: fix build
Date: Fri, 25 Dec 2026 11:36:56 +0000
Message-ID: <607197.patch.f97de4404819@nixpkgs.nixlore.dev>
In-Reply-To: <607197@nixpkgs.nixlore.dev>
References: <607197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607197/commits/f97de4404819a2a95a376df0b50c84daa2a9a151
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/gspread/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/gspread/default.nix b/pkgs/development/python-modules/gspread/default.nix
index 5772954ab7da..075ae5b37346 100644
--- a/pkgs/development/python-modules/gspread/default.nix
+++ b/pkgs/development/python-modules/gspread/default.nix
@@ -10,7 +10,7 @@
   strenum,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "gspread";
   version = "6.2.1";
   pyproject = true;
@@ -18,10 +18,16 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "burnash";
     repo = "gspread";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-j7UNti5N8c1mjw+1qTPIRCWJ6M4Ur0P9sG1uJnp170M=";
   };
 
+  # https://github.com/burnash/gspread/pull/1614
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'flit_core >=3.2,<4' 'flit_core >=3.2,<5'
+  '';
+
   nativeBuildInputs = [ flit-core ];
 
   propagatedBuildInputs = [
@@ -40,8 +46,8 @@ buildPythonPackage rec {
   meta = {
     description = "Google Spreadsheets client library";
     homepage = "https://github.com/burnash/gspread";
-    changelog = "https://github.com/burnash/gspread/blob/${src.tag}/HISTORY.rst";
+    changelog = "https://github.com/burnash/gspread/blob/${finalAttrs.src.tag}/HISTORY.rst";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
