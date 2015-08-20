From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmonad multimonitor support broken
Date: Thu, 20 Aug 2015 18:30:25 +0000
Message-ID: <9372.c133110250@nixpkgs.nixlore.dev>
In-Reply-To: <9372@nixpkgs.nixlore.dev>
References: <9372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9372#issuecomment-133110250
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the advice!
As `Graphics.X11.Xinerama` is in X11-extras, I tried the following:

```
nix-shell -p "haskellngPackages.ghcWithPackages (pkgs: [pkgs.X11 pkgs.X11-extras])"
```

But it failed with the following error:

```
...
Building X11-extras-0.4...
Preprocessing library X11-extras-0.4...

Graphics/X11/Xlib/Extras.hsc:1:12: Warning:
    -fglasgow-exts is deprecated: Use individual extensions instead
[1 of 2] Compiling Graphics.X11.Xlib.Extras ( dist/build/Graphics/X11/Xlib/Extras.hs, dist/build/Graphics/X11/Xlib/Extras.o )

Graphics/X11/Xlib/Extras.hsc:812:25:
    Not in scope: ‘unsafePerformIO’

Graphics/X11/Xlib/Extras.hsc:839:36:
    Not in scope: ‘unsafePerformIO’
builder for ‘/nix/store/4g78gq15crdq7wn5bpvypbnhkpmj9ng4-haskell-X11-extras-0.4.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/ccqd7gk85k3zh2gxq7z89v98w6hsydf9-ghc-7.10.2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ccqd7gk85k3zh2gxq7z89v98w6hsydf9-ghc-7.10.2.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

That seems odd as `unsafePerformIO` should be available in base.
