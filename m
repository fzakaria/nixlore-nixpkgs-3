From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nodePackages: Fix NODE_NIXPKGS_PATH in shell-generate.nix
Date: Sat, 14 Mar 2020 12:58:41 +0000
Message-ID: <82578.patch.f37e7adb7bf8@nixpkgs.nixlore.dev>
In-Reply-To: <82578@nixpkgs.nixlore.dev>
References: <82578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82578/commits/f37e7adb7bf8cf014cf34d63e2d7397fd56f7319
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/shell-generate.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/shell-generate.nix b/pkgs/development/node-packages/shell-generate.nix
index f839d81133dd..aa635b2a81e3 100644
--- a/pkgs/development/node-packages/shell-generate.nix
+++ b/pkgs/development/node-packages/shell-generate.nix
@@ -4,5 +4,5 @@ mkShell {
   buildInputs = [
     bash nodePackages.node2nix
   ];
-  NODE_NIXPKGS_PATH = ./.;
+  NODE_NIXPKGS_PATH = builtins.toString ../../../.;
 }
