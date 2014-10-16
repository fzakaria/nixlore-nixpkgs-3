From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Thu, 16 Oct 2014 18:18:13 +0000
Message-ID: <2689.c59405814@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-59405814
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti `git-annex` now breaks today with:

```
[310 of 470] Compiling Assistant.WebApp.Types ( Assistant/WebApp/Types.hs, dist/build/git-annex/git-annex-tmp/Assistant/WebApp/Types.o )

Assistant/WebApp/Types.hs:40:1:
    Illegal view pattern:  fromPathPiece -> Just dyn_aca4N
    Use ViewPatterns to enable view patterns

Assistant/WebApp/Types.hs:40:1:
    Illegal view pattern:  fromPathPiece -> Just dyn_aca4W
    Use ViewPatterns to enable view patterns

Assistant/WebApp/Types.hs:40:1:
    Illegal view pattern:  fromPathPiece -> Just dyn_aca52
    Use ViewPatterns to enable view patterns

Assistant/WebApp/Types.hs:40:1:
    Illegal view pattern:  fromPathPiece -> Just dyn_aca5j
    Use ViewPatterns to enable view patterns

Assistant/WebApp/Types.hs:40:1:
    Illegal view pattern:  fromPathPiece -> Just dyn_aca5l
    Use ViewPatterns to enable view patterns

Assistant/WebApp/Types.hs:40:1:
    Illegal view pattern:  fromPathPiece -> Just dyn_aca5m
    Use ViewPatterns to enable view patterns
```

This is brand new, even though it seems to be the same version of `git-annex`.
