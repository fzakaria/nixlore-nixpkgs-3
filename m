From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] edk2: enable structuredAttrs
Date: Mon, 28 Dec 2026 00:54:49 +0000
Message-ID: <608285.patch.d9659051ab48@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/d9659051ab48edbf8c4daa50d64dc784010db985
X-GitHub-Login: GaetanLepage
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
