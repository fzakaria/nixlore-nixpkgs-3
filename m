From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] travis: split build into matrix of 3
Date: Fri, 15 Jul 2016 17:03:10 +0000
Message-ID: <16563.c233008946@nixpkgs.nixlore.dev>
In-Reply-To: <16563@nixpkgs.nixlore.dev>
References: <16563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16563#issuecomment-233008946
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So everything seems to be working on some of the latest PRs:

https://travis-ci.org/NixOS/nixpkgs/builds/145050229

@domenkozar One thing I'm confused about is why Nix is trying to build some of these drvs on OS X instead of just downloading them:

```
these derivations will be built:
  /nix/store/10hbs719c0hl6lc7mgfli74cjscdgbs8-python3.5-characteristic-14.1.0.drv
  /nix/store/b9knv9dh1c98jiqg2l5cz1qw133a1vs0-git-2.9.1.drv
  /nix/store/y5lpr6grqrip3s6q1sz3zpmag3a32jn7-python3.5-dogpile.core-0.4.1.drv
  /nix/store/krzdmwdl25abmvc68nrda089ckgwlbnw-python3.5-dogpile.cache-0.5.4.drv
  /nix/store/gn5abmpxv0rlg19d9v60hiljh0kz1vz4-nox-0.0.4.drv
```

Shouldn't these be available in the binary cache?
