From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] jaspr_cli: remove redundant strictDeps / structuredAttrs
Date: Thu, 26 Nov 2026 14:41:52 +0000
Message-ID: <593662.patch.a03d10b625d3@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/a03d10b625d3052d804c8b9babd5608df0929ec3
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144152.hbWcdu2pJZKxoFYQEGafnpLtVkCpIKirjfBeQICK9N0@z>

---
 pkgs/by-name/ja/jaspr_cli/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ja/jaspr_cli/package.nix b/pkgs/by-name/ja/jaspr_cli/package.nix
index 6074c540bfe9..4d0de72601e1 100644
--- a/pkgs/by-name/ja/jaspr_cli/package.nix
+++ b/pkgs/by-name/ja/jaspr_cli/package.nix
@@ -12,9 +12,6 @@ buildDartApplication (finalAttrs: {
   pname = "jaspr_cli";
   version = "0.23.0";
 
-  __structuredAttrs = true;
-  strictDeps = true;
-
   # Fetch the whole monorepo
   src = fetchFromGitHub {
     owner = "schultek";
