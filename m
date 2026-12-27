From: "Eamon Caton" <eamon@cy2sec.comm.eng.osaka-u.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cln: fix build on Darwin after LLVM bump
Date: Sun, 27 Dec 2026 02:36:15 +0000
Message-ID: <607867.patch.178b913b4687@nixpkgs.nixlore.dev>
In-Reply-To: <607867@nixpkgs.nixlore.dev>
References: <607867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607867/commits/178b913b46870ad0be2e78314bc4457e221578a5
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cln/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cl/cln/package.nix b/pkgs/by-name/cl/cln/package.nix
index 0cf74f6ee4f4..e2d5f3d55a63 100644
--- a/pkgs/by-name/cl/cln/package.nix
+++ b/pkgs/by-name/cl/cln/package.nix
@@ -16,6 +16,12 @@ gccStdenv.mkDerivation rec {
 
   buildInputs = [ gmp ];
 
+  # On Darwin GCC with `-g` will run `dsymutil` and then for some reason LLVM as of version 23
+  # will crash with a SIGILL on that (possible upstream LLVM bug since it showed up post-23 bump)
+  env = lib.optionalAttrs gccStdenv.hostPlatform.isDarwin {
+    CXXFLAGS = "-O2";
+  };
+
   meta = {
     description = "C/C++ library for numbers, a part of GiNaC";
     mainProgram = "pi";
