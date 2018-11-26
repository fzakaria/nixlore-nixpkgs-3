From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc: manpages missing
Date: Mon, 26 Nov 2018 21:22:38 +0000
Message-ID: <50325.c441802725@nixpkgs.nixlore.dev>
In-Reply-To: <50325@nixpkgs.nixlore.dev>
References: <50325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50325#issuecomment-441802725
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is what is needed but I am having trouble with `hackage2nix` (see https://github.com/NixOS/cabal2nix/issues/391)

```
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5f56dc3a9b6..4941c403e6c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1185,4 +1185,6 @@ self: super: {
   # });
   libnix = dontCheck super.libnix;

+  pandoc = appendConfigureFlag super.pandoc "--mandir=$out/share/man/man1";
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
```
