From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] logdy: set main.Version
Date: Sun, 20 Dec 2026 15:42:35 +0000
Message-ID: <605095.patch.0540e0f08b54@nixpkgs.nixlore.dev>
In-Reply-To: <605095@nixpkgs.nixlore.dev>
References: <605095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605095/commits/0540e0f08b549bf9418ee8a2ecb13f33db23f47b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logdy/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/logdy/package.nix b/pkgs/by-name/lo/logdy/package.nix
index 417f69877334..cd7b8df53dfd 100644
--- a/pkgs/by-name/lo/logdy/package.nix
+++ b/pkgs/by-name/lo/logdy/package.nix
@@ -19,10 +19,17 @@ buildGoModule (finalAttrs: {
   vendorHash = "sha256-kFhcbBMymzlJ+2zw7l09LJfCdps26Id+VzOehqrLDWU=";
 
   ldflags = [
+    "-X 'main.Version=${finalAttrs.version}'"
     "-s"
-    "-w"
   ];
 
+  # We want both version correct and disabling updates.
+  # As the update message propose curl | sh / brew instruction
+  postPatch = ''
+    substituteInPlace main.go \
+      --replace-fail 'Version != "0.0.0"' 'false'
+  '';
+
   nativeBuildInputs = [ installShellFiles ];
 
   # After the build this derivation will generate two binaries.
