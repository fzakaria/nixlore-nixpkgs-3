From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mistral-vibe: 3.2.2 -> 3.2.3
Date: Tue, 15 Dec 2026 02:21:04 +0000
Message-ID: <602610.patch.dfd02ff0823c@nixpkgs.nixlore.dev>
In-Reply-To: <602610@nixpkgs.nixlore.dev>
References: <602610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602610/commits/dfd02ff0823cd133c4c5e2c61ee86f38f59197eb
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215022104.ZyERyKWJACRugrAK_Iku2mod1rstzPjfcuVblq8Zq_c@z>

---
 pkgs/by-name/mi/mistral-vibe/package.nix | 4 ++--
 pkgs/by-name/mi/mistral-vibe/vibe-rs.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index 05231edf9fc5..33d16df67c50 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mistral-vibe";
-  version = "3.2.2";
+  version = "3.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "mistral-vibe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GQWnuzgEtdEdzGSpnZteVR+63TtqzeEYU5dBrKxcFqg=";
+    hash = "sha256-IMzugOeCKewAuCEwj8uM+N5l5L5StLd/LrwcdOkU4HI=";
   };
 
   patches = [
diff --git a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
index a2b4db00887c..6b845bc545e7 100644
--- a/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
+++ b/pkgs/by-name/mi/mistral-vibe/vibe-rs.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/vibe/cli-rust";
 
-  cargoHash = "sha256-RDXhp7Mgg6YT2OlPzLSqW0AhjM/JMqZRwvFqKwePG08=";
+  cargoHash = "sha256-tqs7ko+60Q5/hhlR75y3VMW95CzaT1o3swkF1Vz4oEM=";
 
   nativeBuildInputs = [
     pkg-config
