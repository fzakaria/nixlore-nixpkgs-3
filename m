From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkl: init at 2019.0.117
Date: Thu, 27 Sep 2018 04:34:14 +0000
Message-ID: <47182.c424956110@nixpkgs.nixlore.dev>
In-Reply-To: <47182@nixpkgs.nixlore.dev>
References: <47182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47182#issuecomment-424956110
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's >800M download after all, and the "build" operations are really trivial. It makes no sense to put it in the binary cache.

Aside from the benefit @orivej mentioned with the double-space use, there's a second benefit for this particular use case: Intel distributes the src package as a massive tar of all the architecture binaries, and we're filtering it to a subset of what we need -- so the final binary package is actually smaller than the starting "source" package (though still huge):

```
λ brh nixpkgs →  du -sh $(nix-build . -A mkl.src)
836M    /nix/store/xlwgac8h9s1rpqjp3ycwzza2bnzm61yv-l_mkl_2019.0.117.tgz

λ brh nixpkgs →  du -sh $(nix-build . -A mkl)
626M    /nix/store/p2qhmh8fn94p8fwy24d46y7fl5lcyh8k-mkl-2019.0.117
```

I'd prefer to omit `preferLocalBuild` for that reason, plus I'd like my own machines to share the binary with each other, plus it's irrelevant (for now) for Hydra.  The idea with the fixed output fetch for the initial `src` tarball seems nice; I've never looked at those and have been meaning to investigate how they work for things like TexLive.  Is there some documentation I can read up on them?  It looks to me like that fetchzip package still depends on stdenv and would be rebuilt on a change?
