From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flask-session: fix build with flit_core 4.2.0, finalAttrs
Date: Sat, 26 Dec 2026 18:00:45 +0000
Message-ID: <607713.patch.6a84baf1ffa1@nixpkgs.nixlore.dev>
In-Reply-To: <607713@nixpkgs.nixlore.dev>
References: <607713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607713/commits/6a84baf1ffa1cd67e6ff2b66e63c0c545c1c59e9
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flask-session/default.nix        | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/flask-session/default.nix b/pkgs/development/python-modules/flask-session/default.nix
index c2e7fcd81481..b33284ebcd43 100644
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
@@ -31,10 +31,15 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pallets-eco";
     repo = "flask-session";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-QLtsM0MFgZbuLJPLc5/mUwyYc3bYxildNKNxOF8Z/3Y=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'flit_core<4' 'flit_core'
+  '';
+
   build-system = [ flit-core ];
 
   dependencies = [
@@ -71,8 +76,8 @@ buildPythonPackage rec {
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
