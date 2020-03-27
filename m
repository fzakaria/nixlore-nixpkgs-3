From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do you work around broken haskell packages?
Date: Fri, 27 Mar 2020 18:27:10 +0000
Message-ID: <83383.c605200048@nixpkgs.nixlore.dev>
In-Reply-To: <83383@nixpkgs.nixlore.dev>
References: <83383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83383#issuecomment-605200048
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `nixpkgs` provided tools like `haskell.lib.doJailbreak` to make package ignore its bounds - for example:

```
nix-shell -p '(haskellPackages.ghcWithPackages (p: [(haskell.lib.doJailbreak p.beam-core)] ))'
```

although it's probably better to start a small overlay as in your case you might need to fix more than just a top-level package. In my case `doJailbreak` won't help with building `beam-core` with `ghc883` due to `MonadFail` (easily fixable):
```
Database/Beam/Backend/SQL/Row.hs:70:3: error:
    ‘fail’ is not a (visible) method of class ‘Monad’
   |
70 |   fail = FromBackendRowM . liftF . FailParseWith .
```

What I do in such case is I fork the package from upstream, fix the bug, create a PR and for time being I use my fork instead via overlay.

Make sure to read  https://nixos.org/nixpkgs/manual/#haskell and https://github.com/Gabriel439/haskell-nix

Also don't waste time with `stack`, in Nix/OS context it's completely redundant concept.
