From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmonad-with-packagages needlessly conflicts with ghc
Date: Sat, 04 May 2019 14:16:48 +0000
Message-ID: <60914.c489330903@nixpkgs.nixlore.dev>
In-Reply-To: <60914@nixpkgs.nixlore.dev>
References: <60914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60914#issuecomment-489330903
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would fix it:

```diff
--- i/pkgs/applications/window-managers/xmonad/wrapper.nix
+++ w/pkgs/applications/window-managers/xmonad/wrapper.nix
@@ -8,8 +8,7 @@ in stdenv.mkDerivation {
   nativeBuildInputs = [ makeWrapper ];

   buildCommand = ''
-    mkdir -p $out/bin $out/share
-    ln -s ${xmonadEnv}/share/man $out/share/man
+    install -D ${xmonadEnv}/share/man/man1/xmonad.1.gz $out/share/man/man1/xmonad.1.gz
     makeWrapper ${xmonadEnv}/bin/xmonad $out/bin/xmonad \
       --set NIX_GHC "${xmonadEnv}/bin/ghc" \
       --set XMONAD_XMESSAGE "${xmessage}/bin/xmessage"
```

But do we really need to use `ghcWithPackages (self: [ self.xmonad ] ++ packages self);` for this package?
This make ghc a runtime dependency.

So your problem would also be fixed if you install only `xmonad-with-packages` becaues that gives you ghc for free ;)
