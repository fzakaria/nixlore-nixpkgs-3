From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logdy: set main.Version
Date: Sun, 20 Dec 2026 15:42:35 +0000
Message-ID: <605095.patch.4a54985b7693@nixpkgs.nixlore.dev>
In-Reply-To: <605095@nixpkgs.nixlore.dev>
References: <605095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605095/commits/4a54985b7693078ee4bd82d99b53459aa24dd58d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logdy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/logdy/package.nix b/pkgs/by-name/lo/logdy/package.nix
index 417f69877334..1edc15a74ce8 100644
--- a/pkgs/by-name/lo/logdy/package.nix
+++ b/pkgs/by-name/lo/logdy/package.nix
@@ -19,8 +19,8 @@ buildGoModule (finalAttrs: {
   vendorHash = "sha256-kFhcbBMymzlJ+2zw7l09LJfCdps26Id+VzOehqrLDWU=";
 
   ldflags = [
+    "-X 'main.Version=${finalAttrs.version}'"
     "-s"
-    "-w"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
