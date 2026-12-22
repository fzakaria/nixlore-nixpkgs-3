From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kiro-cli-unwrapped: 3.10.2 -> 3.13.0
Date: Tue, 22 Dec 2026 21:03:24 +0000
Message-ID: <606140.patch.b812993d88a5@nixpkgs.nixlore.dev>
In-Reply-To: <606140@nixpkgs.nixlore.dev>
References: <606140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606140/commits/b812993d88a5964ee10d1dc0359789879e35c75b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiro-cli-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix b/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
index 5193b4b37e2d..3ac32c1a5bd2 100644
--- a/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
+++ b/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
@@ -14,7 +14,7 @@
 # That is handled by the kiro-cli package, which wraps this one in an FHS env.
 stdenv.mkDerivation (finalAttrs: {
   pname = "kiro-cli-unwrapped";
-  version = "3.10.2";
+  version = "3.13.0";
 
   __structuredAttrs = true;
 
@@ -23,17 +23,17 @@ stdenv.mkDerivation (finalAttrs: {
       # Since 3.0, macOS ships as a single universal tarball.
       darwin = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-universal-darwin.tar.gz";
-        hash = "sha256-H80BBlboVMcf2AZ0wcrWy9wLF7T0fkiLL/GaEOjm0aQ=";
+        hash = "sha256-r3tKy3CNBRHF7fE0PvKoRK+FNzHa4BrdIEIvrc6rE7g=";
       };
     in
     {
       x86_64-linux = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-x86_64-linux.tar.gz";
-        hash = "sha256-r5mHBBL0De/fgQJKVUZOemhE0ihAzCBvqH7bVS1eItA=";
+        hash = "sha256-16RQfmIe0pW+iIwjtREH0dLx7I5eGyIaWfrXw+mHrBU=";
       };
       aarch64-linux = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-aarch64-linux.tar.gz";
-        hash = "sha256-xPu7fhhjLD+gVK/PANqEsL5C7x/YL8F9w3IE026RQk4=";
+        hash = "sha256-iISyps6ZAh3rVXL/y5MI4gaEl39Q+njdgfsZHL31xzg=";
       };
       aarch64-darwin = darwin;
     }
