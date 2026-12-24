From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bloaty: pin to llvmPackages_22
Date: Thu, 24 Dec 2026 12:29:30 +0000
Message-ID: <606889.patch.0e2abc2d9c9a@nixpkgs.nixlore.dev>
In-Reply-To: <606889@nixpkgs.nixlore.dev>
References: <606889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606889/commits/0e2abc2d9c9acbf83da2092b91dc7ccc36fbe938
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails on `master` as https://hydra.nixos.org/build/358188502:

```
Failed Tests (1):
  bloaty :: macho/inlines.test
```
---
 pkgs/by-name/bl/bloaty/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/bloaty/package.nix b/pkgs/by-name/bl/bloaty/package.nix
index 6ecf4c54d756..d44c43877396 100644
--- a/pkgs/by-name/bl/bloaty/package.nix
+++ b/pkgs/by-name/bl/bloaty/package.nix
@@ -12,9 +12,10 @@
   gtest,
   pkg-config,
   lit,
-  llvmPackages,
+  llvmPackages_22,
 }:
 let
+  llvmPackages = llvmPackages_22;
   # Old vendored package which has no other use than here, so not packaged in nixpkgs.
   demumble = fetchFromGitHub {
     owner = "nico";
