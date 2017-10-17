From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proot: static by default, bump to 2017-10-15
Date: Tue, 17 Oct 2017 23:03:25 +0000
Message-ID: <30495.c337402244@nixpkgs.nixlore.dev>
In-Reply-To: <30495@nixpkgs.nixlore.dev>
References: <30495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30495#issuecomment-337402244
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also run into many problems with using proot with nixpkgs caused by bash scripts failing during builds (configure scripts and some pieces of stdenv). Example:
```
~/nix/store/qa70drryzanjlz1wwshpz60vhmbrr87k-proot-5.1.0/bin/proot \
  -b $HOME/nix:/nix nix-build . -p A nix-info
```
fails with
```
/nix/store/xy2lw4card1wml5s5s6qv1fx7gm702ib-patchelf-0.9/nix-support/setup-hook:
xrealloc: jobs.c:773: cannot allocate 8388608 bytes (933888 bytes allocated)
```

This seems to be a known problem: proot-me/PRoot#43. It seems like since release 5.1.0 in 2014 this problem was resolved, I guess, by https://github.com/proot-me/PRoot/commit/51b0d4153b39afbb4020c7bbf67abce07e19365b . It would be nice to have updated proot in nixpkgs, I think.
