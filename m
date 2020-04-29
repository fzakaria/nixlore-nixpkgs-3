From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt5: qtdeclarative pkg-config missing an include path
Date: Wed, 29 Apr 2020 14:29:00 +0000
Message-ID: <52457.c621247998@nixpkgs.nixlore.dev>
In-Reply-To: <52457@nixpkgs.nixlore.dev>
References: <52457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52457#issuecomment-621247998
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed using the patch below that cc-wrapper only includes the dependency include paths, not qtsvg’s own include path so I am still not sure how it gets into `QMAKE_DEFAULT_INCDIRS`.

```patch
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -33,6 +33,7 @@ mkDerivation (args // {
 
     fixQtBuiltinPaths . '*.pr?'
   '';
+  preBuild = ''echo $NIX_CFLAGS_COMPILE; die'';
 
   postFixup = ''
     if [ -d "''${!outputDev}/lib/pkgconfig" ]; then
```
