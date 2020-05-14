From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: Use optimizations, for a 25% speedup.
Date: Thu, 14 May 2020 04:34:31 +0000
Message-ID: <84072.c628380643@nixpkgs.nixlore.dev>
In-Reply-To: <84072@nixpkgs.nixlore.dev>
References: <84072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84072#issuecomment-628380643
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @FRidh and @jtojnar for the further reviews! Just pushed a version which I believe makes all the suggested changes.

I've tested this version in the same way as the previous version:

> Tested this new version of this PR on all Python versions -- attributes python39, python38, python37, python36, python35, python27 -- and the build logs show the intended changes are present.

One of the patches (for 3.7) comes via plain `fetchurl` instead of `fetchpatch`, because the latter produced the following error:
```
$ nix-build . -A python3Minimal 
error: anonymous function at
  /home/greg/n/nix/pkgs/pkgs/build-support/fetchurl/boot.nix:5:1
  called with unexpected argument 'meta', at
  /home/greg/n/nix/pkgs/pkgs/build-support/fetchpatch/default.nix:18:1
(use '--show-trace' to show detailed location information)
```

From the discussion in this thread about a similar error:
https://discourse.nixos.org/t/how-to-patch-in-an-overlay/3678
I believe what triggers that is that 3.7 is used in the transitive dependencies of `fetchpatch` itself.
