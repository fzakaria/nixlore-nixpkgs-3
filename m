From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest (pytest_30 and pytest_32) fail to build on Python 3.5
Date: Wed, 13 Sep 2017 10:08:49 +0000
Message-ID: <29301.c329121963@nixpkgs.nixlore.dev>
In-Reply-To: <29301@nixpkgs.nixlore.dev>
References: <29301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29301#issuecomment-329121963
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clarification: the output (roughly) matches _with my earlier output_ (but not with yours), starting like so:

```
nix-build https://github.com/NixOS/nixpkgs/archive/cd286d4d28883ee676815d6f5465432009f66dd4.tar.gz -A python35.pkgs.pytest_32
downloading ‘https://github.com/NixOS/nixpkgs/archive/cd286d4d28883ee676815d6f5465432009f66dd4.tar.gz’... [11388/12232 KiB, 746.0 KiB/s]
unpacking ‘https://github.com/NixOS/nixpkgs/archive/cd286d4d28883ee676815d6f5465432009f66dd4.tar.gz’...
these derivations will be built:
  /nix/store/7pf98yliywv7fzldcbmljrs8yq0fsfls-python3.5-pytest-3.2.1.drv
```

I have just reproduced this with a fresh checkout of the nixpkgs source from git; i.e. doing a fresh clone from github followed by

```
nix-shell -K -I nixpkgs=. --show-trace --pure
```

and the problem persists.

My "base system" is NixOS 17.03; but it is my understanding that Nix/NixOS is designed precisely such that this doesn't/shoudn't matter.

I am not aware of any overlays or other overrides (the term was new to me, so I doubt I would have configured such things myself). Is there a way to ensure all such mechanisms are turned off and cannot affect the build?

I have removed all channels from my system; whenever I build I build with a specific path to a checkout of `nixpkgs`, so I doubt that could affect the build.
