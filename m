From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Fri, 24 Oct 2014 06:02:42 +0000
Message-ID: <2689.c60347995@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-60347995
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In terms of debugging this myself, I would be up to do that if I knew what to do. You mention looking in the Paths_ file - when/where does this get generated? Do I have to build ghc locally? 

The idea is to build GHC locally just like Hydra does but without doing the ‘install and delete build artefacts’. So what you would do is something like `nix-shell --pure -A haskellPackages.ghcPlain` followed by `unpackPhase` then followed by whatever is needed to build it, probably `configurePhase && buildPhase`. 

After it (hopefully) builds fine, you would go into `utils/haddock/dist/build/autogen` where there should be two files, one `.hs` file with stuff like version which interests us and one `.h` file with macros defined by cabal, which actually also interests us. It should be something like this:

```
[shana@lenalee:~/programming/ghc]$ l utils/haddock/dist/build/autogen/
total 20K
drwxr-xr-x 2 shana shana 4.0K Aug  8 04:14 .
drwxr-xr-x 7 shana shana 4.0K Aug  8 04:41 ..
-rw------- 1 shana shana 4.4K Aug  8 04:14 cabal_macros.h
-rw------- 1 shana shana 1.3K Aug  8 04:14 Paths_haddock.hs
```

You would also want to confirm that you actually did manage to obtain a ‘broken’ build: you should locate the haddock binary generated, `file . -iname haddock` should tell you where it was put. It will most likely be in `inplace/bin/haddock` or `inplace/lib/bin/haddock`, either one should work, one is just a wrapper that sets some env vars so GHC can generate its own docs.

If `--version` there shows 2.14.3 then we have a problem because the only way to debug this further would be with a shell on Hydra. If it is 0.14.3 then great. In either case it would be great if you could post the `.h` and the `.hs` files.

If it is 0.14.3 then yes, running `haddock -h -o /tmp` over the contents of `Bug298.hs` should give you a HTML file in `/tmp`. If that links to operators with `^` in them in the same file correctly then we confirm we are at least on 2.14.3 and no weird binary switching is happening, although I don't really doubt that is the case.

@peti , my best guess is that through OSX impurity, Hydra and people actually running and using OSX happen to end up using a different CPP and problems come from there. But it is only a guess and fairly unfounded one, I just don't have anything better.

We can test the patch by creating a branch off master, applying the patch in nixpkgs tree and asking Hydra to build it, I don't see any other way. I of course would rather not have such a hack in place but in light of the lack of ability to debug this properly through access to Hydra, I don't think there's much more anyone can do than patch it and hope purity work makes this go away later.
