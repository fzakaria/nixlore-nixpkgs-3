From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig_0_14: fix build on Darwin with Clang 23
Date: Tue, 29 Dec 2026 06:23:03 +0000
Message-ID: <608823.patch.3e2804ef9b66@nixpkgs.nixlore.dev>
In-Reply-To: <608823@nixpkgs.nixlore.dev>
References: <608823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608823/commits/3e2804ef9b66b5afedaa6d4a270f0bc580832eee
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
index 87f0f83048a5..8cae47dfba86 100644
--- a/pkgs/development/compilers/zig/generic.nix
+++ b/pkgs/development/compilers/zig/generic.nix
@@ -66,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
       (
         stdenv.hostPlatform.isDarwin
         && builtins.elem (lib.versions.majorMinor finalAttrs.version) [
+          "0.14"
           "0.15"
           "0.16"
         ]
