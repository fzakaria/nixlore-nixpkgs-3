From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: 0.10.0 -> 0.11.0
Date: Sat, 09 Nov 2019 14:08:40 +0000
Message-ID: <73104.c552103888@nixpkgs.nixlore.dev>
In-Reply-To: <73104@nixpkgs.nixlore.dev>
References: <73104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73104#issuecomment-552103888
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, nix-review fails with me, with a No space left on device error, so I can't test it :-/

Do you happen to be using [`boot.tmpOnTmpfs`](https://nixos.org/nixos/options.html#tmp)? If so, then you need something along the lines of:

```nix
    # Use an a tmpdir with unlimited space (as opposed to /tmp)
    systemd.services."nix-daemon".environment.TMPDIR = "/nix/tmp";
```

BTW, [my cachix](https://r-doronbehar.cachix.org/) has a build of this derivation.

> Can you tell me more on how this fixes #70646?

TBH, and @worldofpeace should be cc'd, I don't know why it failed on hydra in the first place, as it always builds locally. it seems to be only a matter of resources, hence the removed `broken` flag. If it'll keep fail on hydra, I think the matter should be treated by someone with access to hydra's settings. See my comment: https://github.com/NixOS/nixpkgs/issues/70646#issuecomment-549086459 .
