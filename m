From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/30] opencl-clhpp: pin to ruby 3.4
Date: Wed, 03 Jun 2026 06:04:00 +0000
Message-ID: <527421.patch.e9ddc4cb2197@nixpkgs.nixlore.dev>
In-Reply-To: <527421@nixpkgs.nixlore.dev>
References: <527421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527421/commits/e9ddc4cb21972759f520b5ecd3c30632caba80b4
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencl-clhpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opencl-clhpp/package.nix b/pkgs/by-name/op/opencl-clhpp/package.nix
index 0ef6776ff350..aab4277708c2 100644
--- a/pkgs/by-name/op/opencl-clhpp/package.nix
+++ b/pkgs/by-name/op/opencl-clhpp/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   python3,
-  ruby,
+  ruby_3_4,
   opencl-headers,
   khronos-ocl-icd-loader,
   testers,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
   checkInputs = [ khronos-ocl-icd-loader ];
-  nativeCheckInputs = [ ruby ];
+  nativeCheckInputs = [ ruby_3_4 ];
 
   cmakeFlags = [
     (lib.cmakeBool "OPENCL_CLHPP_BUILD_TESTING" finalAttrs.finalPackage.doCheck)
