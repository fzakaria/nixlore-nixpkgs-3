From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmonad multimonitor support broken
Date: Thu, 20 Aug 2015 17:13:52 +0000
Message-ID: <9372.c133079628@nixpkgs.nixlore.dev>
In-Reply-To: <9372@nixpkgs.nixlore.dev>
References: <9372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9372#issuecomment-133079628
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haskell wiki has some [suggestions](https://wiki.haskell.org/Xmonad/Frequently_asked_questions#xmonad_does_not_detect_my_multi-head_setup) for debugging multi monitors trouble, so I tried to run the command using a nix-shell with the version of ghc that I suppose xmonad is using:
```
nix-shell -p haskellngPackages.ghc --pure
> ghc -e Graphics.X11.Xinerama.compiledWithXinerama
<interactive>:1:1:
    Not in scope: `Graphics.X11.Xinerama.compiledWithXinerama'
```
Note:
xmonad was installed via configuration.nix `xserver.windowManager.xmonad.enable` option.
