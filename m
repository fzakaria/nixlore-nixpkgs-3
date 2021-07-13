From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide middle-ground overlay between pkgsMusl and pkgsStatic
Date: Tue, 13 Jul 2021 21:06:39 +0000
Message-ID: <61575.c879403341@nixpkgs.nixlore.dev>
In-Reply-To: <61575@nixpkgs.nixlore.dev>
References: <61575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61575#issuecomment-879403341
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 I just built a fairly complex program with TH using the static RTS trick and it worked smoothly.
This is the overlay I used:
```nix
  self: super:
  { haskell = self.lib.recursiveUpdate super.haskell
    { compiler.ghc8104 =
      (super.haskell.compiler.ghc8104.override
        { enableRelocatedStaticLibs = true;
          enableIntegerSimple = true;
          enableShared = false;
        }).overrideAttrs (old:
        { preConfigure = ''
            ${old.preConfigure or ""}
            echo "GhcLibHcOpts += -fPIC -fexternal-dynamic-refs" >> mk/build.mk
            echo "GhcRtsHcOpts += -fPIC -fexternal-dynamic-refs" >> mk/build.mk
          '';
        });
    };
  }
```
Are there any downsides with a static RTS or can we just do that by default in `pkgsStatic`? 
Btw, it seems to work only in recent GHC versions, so it's not possible to apply it to all `haskell.compiler`s.
