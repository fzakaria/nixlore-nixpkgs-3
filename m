From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bustle broken
Date: Thu, 14 Mar 2019 00:54:19 +0000
Message-ID: <56710.c472662399@nixpkgs.nixlore.dev>
In-Reply-To: <56710@nixpkgs.nixlore.dev>
References: <56710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56710#issuecomment-472662399
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails even without `hgettext`

```patch
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -605,13 +605,15 @@ self: super: {
   sets = dontCheck super.sets;
 
   # Install icons, metadata and cli program.
-  bustle = overrideCabal super.bustle (drv: {
+  bustle = (disableCabalFlag (overrideCabal super.bustle (drv: {
     buildDepends = [ pkgs.libpcap ];
     buildTools = with pkgs.buildPackages; [ gettext perl help2man ];
     postInstall = ''
       make install PREFIX=$out
     '';
-  });
+  })) "hgettext").override {
+    hgettext = null;
+  };
 
   # Byte-compile elisp code for Emacs.
   ghc-mod = overrideCabal super.ghc-mod (drv: {
```

for the same reason, opened an [issue](https://gitlab.freedesktop.org/bustle/bustle/issues/13) upstream.
