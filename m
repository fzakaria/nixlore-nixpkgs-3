From: "Luna Schwalbe" <dev@luna.gl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm: enable zstd support
Date: Sat, 18 Jul 2026 10:06:46 +0000
Message-ID: <543183.patch.b97274d13827@nixpkgs.nixlore.dev>
In-Reply-To: <543183@nixpkgs.nixlore.dev>
References: <543183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543183/commits/b97274d138271f3b63cad706165b8e8b078d3d52
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 663ab44f7af5..f47636ed6bf1 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -21,6 +21,7 @@
   version,
   release_version,
   zlib,
+  zstd,
   which,
   sysctl,
   buildLlvmPackages,
@@ -293,6 +294,7 @@ stdenv.mkDerivation (
     propagatedBuildInputs = [
       ncurses
       zlib
+      zstd
     ];
 
     nativeCheckInputs = [
