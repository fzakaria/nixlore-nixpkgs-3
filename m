From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] gccStdenv: keep the SDK on Darwin
Date: Thu, 31 Dec 2026 13:01:31 +0000
Message-ID: <609808.patch.9fcedf225011@nixpkgs.nixlore.dev>
In-Reply-To: <609808@nixpkgs.nixlore.dev>
References: <609808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609808/commits/9fcedf2250119e7a7e7bb0a1894a6797548bb281
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`extraBuildInputs` was replaced to remove libcxx, which hasn't been in that list since 465140765405. It now only contains `apple-sdk`. Dropping the SDK breaks packages that need the libraries it propagates, such as libiconv.

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/top-level/all-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3904b9c28fa0..19cd9c395fdc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2863,13 +2863,13 @@ with pkgs;
     if stdenv.cc.isGNU then
       stdenv
     else
-      stdenv.override {
+      stdenv.override (old: {
         cc = buildPackages.gcc;
         allowedRequisites = null;
-        # Remove libcxx/libcxxabi, and add clang for AS if on darwin (it uses
-        # clang's internal assembler).
-        extraBuildInputs = lib.optional stdenv.hostPlatform.isDarwin clang.cc;
-      };
+        # Add clang for AS if on darwin (it uses clang's internal assembler).
+        extraBuildInputs =
+          (old.extraBuildInputs or [ ]) ++ lib.optional stdenv.hostPlatform.isDarwin clang.cc;
+      });
 
   gcc13Stdenv = overrideCC gccStdenv buildPackages.gcc13;
   gcc14Stdenv = overrideCC gccStdenv buildPackages.gcc14;
