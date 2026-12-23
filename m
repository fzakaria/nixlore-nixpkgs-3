From: =?utf-8?q?Jakub_Koz=C5=82owski?= <kubukoz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blood: add git to PATH
Date: Wed, 23 Dec 2026 00:52:31 +0000
Message-ID: <606226.patch.92c230eecb57@nixpkgs.nixlore.dev>
In-Reply-To: <606226@nixpkgs.nixlore.dev>
References: <606226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606226/commits/92c230eecb575f6c633fb58f07a18b7d75c37704
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/bl/blood/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blood/package.nix b/pkgs/by-name/bl/blood/package.nix
index 3c84165eaa19..7a8a150bb2a3 100644
--- a/pkgs/by-name/bl/blood/package.nix
+++ b/pkgs/by-name/bl/blood/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchFromGitHub,
+  gitMinimal,
   makeBinaryWrapper,
   patchelf,
   llvmPackages,
@@ -37,8 +38,10 @@ let
   };
 
   # Blood compiles through Clang and links with lld. The nixpkgs Clang
-  # wrapper lets the linker find libc and the CRT objects.
+  # wrapper lets the linker find libc and the CRT objects. `blood pkg`
+  # fetches packages with Git.
   toolchainPath = lib.makeBinPath [
+    gitMinimal
     llvmPackages.clang
     llvmPackages.lld
   ];
