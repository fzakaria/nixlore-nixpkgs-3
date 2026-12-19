From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shishi: fix `tests` eval
Date: Sat, 19 Dec 2026 21:04:28 +0000
Message-ID: <604797.patch.0773faca0660@nixpkgs.nixlore.dev>
In-Reply-To: <604797@nixpkgs.nixlore.dev>
References: <604797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604797/commits/0773faca06609550e8be5ec04650ce7a62bf4ee1
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

```
$ nix-instantiate -A shishi.tests
error:
       … while evaluating the attribute 'drvPath'
         at lib/customisation.nix:422:13:
          421|             assert condition;
          422|             drv.drvPath;
             |             ^
          423|           outPath =

       … while selecting an attribute
         at «nix-internal»/derivation-internal.nix:50:17:
           49|       outPath = strict.${outputName};
           50|       drvPath = strict.drvPath;
             |                 ^
           51|       type = "derivation";

       … while evaluating derivation 'shishi-static-x86_64-unknown-linux-musl-1.0.3'

       … while evaluating derivation 'gnutls-static-x86_64-unknown-linux-musl-3.8.14'

       … while evaluating derivation 'leancrypto-static-x86_64-unknown-linux-musl-1.9.1'

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'sharedLibrary' missing
```
---
 pkgs/by-name/le/leancrypto/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
index 10191121a067..c3a6f87baaee 100644
--- a/pkgs/by-name/le/leancrypto/package.nix
+++ b/pkgs/by-name/le/leancrypto/package.nix
@@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
   __structuredAttrs = true;
 
   # Force static linking to optimize closure; see gnutls.
-  postInstall = ''
+  postInstall = lib.optionalString stdenv.hostPlatform.hasSharedLibraries ''
     rm "$out"/lib/*${stdenv.hostPlatform.extensions.sharedLibrary}*
   '';
 
