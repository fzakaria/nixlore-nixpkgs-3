From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valgrind: fix cross compilation
Date: Sat, 26 Dec 2026 22:37:11 +0000
Message-ID: <607805.patch.8e0473800e8e@nixpkgs.nixlore.dev>
In-Reply-To: <607805@nixpkgs.nixlore.dev>
References: <607805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607805/commits/8e0473800e8e3270d0470d3a29c798f31067bff4
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugs.kde.org/show_bug.cgi?id=527723
---
 pkgs/by-name/va/valgrind/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
index 1ff9b06ef834..e171a46ce7a6 100644
--- a/pkgs/by-name/va/valgrind/package.nix
+++ b/pkgs/by-name/va/valgrind/package.nix
@@ -46,6 +46,15 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://git.yoctoproject.org/poky/plain/meta/recipes-devtools/valgrind/valgrind/use-appropriate-march-mcpu-mfpu-for-ARM-test-apps.patch?id=b7a9250590a16f1bdc8c7b563da428df814d4292";
       sha256 = "sha256-sBZzn98Sf/ETFv8ubivgA6Y6fBNcyR8beB3ICDAyAH0=";
     })
+  ]
+  ++ lib.optionals (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) [
+    # https://bugs.kde.org/show_bug.cgi?id=527723
+    (fetchpatch {
+      name = "configure-arm64-probes-cross.patch";
+      url = "https://sourceware.org/git/?p=valgrind.git;a=patch;h=74e91f2970fc90a76f616c679a81b98e1f303257";
+      excludes = [ "NEWS" ];
+      hash = "sha256-ESIF3kvjtBKT21IY5u9P25oS18gj/Hvw3ZY+SUDWC8s=";
+    })
   ];
 
   outputs = [
