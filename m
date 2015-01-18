From: "Moritz Kiefer" <moritz.kiefer@purelyfunctional.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Patch sh paths
Date: Sun, 18 Jan 2015 21:17:54 +0000
Message-ID: <5833.patch.9b7e398a3cee@nixpkgs.nixlore.dev>
In-Reply-To: <5833@nixpkgs.nixlore.dev>
References: <5833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5833/commits/9b7e398a3cee2dac3d9ec3541762fc6ee5d73d48
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/openjdk8.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/openjdk/openjdk8.nix b/pkgs/development/compilers/openjdk/openjdk8.nix
index 5a50322577a0..da53ca7c7678 100644
--- a/pkgs/development/compilers/openjdk/openjdk8.nix
+++ b/pkgs/development/compilers/openjdk/openjdk8.nix
@@ -61,6 +61,8 @@ stdenv.mkDerivation {
   ];
   preConfigure = ''
     chmod +x configure
+    substituteInPlace configure --replace /bin/bash "$shell"
+    substituteInPlace ../hotspot-${repover}/make/linux/adlc_updater --replace /bin/sh "$shell"
   '';
   configureFlags = [
     "--with-freetype=${freetype}"
