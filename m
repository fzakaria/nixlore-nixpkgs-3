From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] microsoft-gsl: fix build with clang
Date: Sat, 26 Dec 2026 20:02:08 +0000
Message-ID: <607742.patch.192ad8b98397@nixpkgs.nixlore.dev>
In-Reply-To: <607742@nixpkgs.nixlore.dev>
References: <607742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607742/commits/192ad8b98397e398f57bd60a173f4da060544bf0
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/mi/microsoft-gsl/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/microsoft-gsl/package.nix b/pkgs/by-name/mi/microsoft-gsl/package.nix
index e1c124128363..f020188ad9c5 100644
--- a/pkgs/by-name/mi/microsoft-gsl/package.nix
+++ b/pkgs/by-name/mi/microsoft-gsl/package.nix
@@ -32,7 +32,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # C++17 required by latest gtest
-  env.NIX_CFLAGS_COMPILE = "-std=c++17";
+  env.NIX_CFLAGS_COMPILE = toString (
+    [ "-std=c++17" ]
+    # upstream tests use -Weverything -Werror
+    ++ lib.optionals stdenv.cc.isClang [ "-Wno-error" ]
+  );
 
   doCheck = true;
 
