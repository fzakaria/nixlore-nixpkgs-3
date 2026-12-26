From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edk2: enable structuredAttrs
Date: Sat, 26 Dec 2026 22:28:59 +0000
Message-ID: <607798.patch.d9659051ab48@nixpkgs.nixlore.dev>
In-Reply-To: <607798@nixpkgs.nixlore.dev>
References: <607798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607798/commits/d9659051ab48edbf8c4daa50d64dc784010db985
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edk2/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index 9803d569027e..56e9cc5809f9 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -165,6 +165,8 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   };
 
+  __structuredAttrs = true;
+
   passthru = {
     # exercise a channel blocker
     tests = {
@@ -204,6 +206,7 @@ stdenv.mkDerivation (finalAttrs: {
           ]
           ++ attrs.nativeBuildInputs or [ ];
           strictDeps = true;
+          __structuredAttrs = true;
 
           prePatch = ''
             rm -rf BaseTools
