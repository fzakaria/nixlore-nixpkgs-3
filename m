From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/52] python3Packages.flask-session: fix build with flit_core 4.2.0, finalAttrs
Date: Sun, 04 Oct 2026 18:44:04 +0000
Message-ID: <570239.patch.52f29cf3e02e@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/52f29cf3e02e754e72085f10f0a8198af41145c7
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/flask-session/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/flask-session/default.nix b/pkgs/development/python-modules/flask-session/default.nix
index c2e7fcd81481..daab5ee90e2d 100644
--- a/pkgs/development/python-modules/flask-session/default.nix
+++ b/pkgs/development/python-modules/flask-session/default.nix
@@ -23,7 +23,7 @@
   python-memcached,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "flask-session";
   version = "0.8.0";
   pyproject = true;
@@ -31,11 +31,12 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pallets-eco";
     repo = "flask-session";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-QLtsM0MFgZbuLJPLc5/mUwyYc3bYxildNKNxOF8Z/3Y=";
   };
 
   build-system = [ flit-core ];
+  pythonRelaxBuildSystem = [ "flit-core" ];
 
   dependencies = [
     cachelib
@@ -71,8 +72,8 @@ buildPythonPackage rec {
   meta = {
     description = "Flask extension that adds support for server-side sessions";
     homepage = "https://github.com/pallets-eco/flask-session";
-    changelog = "https://github.com/pallets-eco/flask-session/releases/tag/${version}";
+    changelog = "https://github.com/pallets-eco/flask-session/releases/tag/${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ zhaofengli ];
   };
-}
+})
