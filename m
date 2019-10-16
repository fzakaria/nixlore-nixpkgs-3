From: "multun" <multun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototool: 1.8.0 -> 1.9.0
Date: Wed, 16 Oct 2019 16:53:01 +0000
Message-ID: <71224.c542794126@nixpkgs.nixlore.dev>
In-Reply-To: <71224@nixpkgs.nixlore.dev>
References: <71224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71224#issuecomment-542794126
X-GitHub-Login: multun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not work for me, am I doing something wrong?

```
$ nix-shell -p nix-review --run "nix-review pr 71224"
$ git fetch --force https://github.com/NixOS/nixpkgs master:refs/nix-review/0 pull/71224/head:refs/nix-review/1
$ git worktree add /home/multun/.cache/nix-review/pr-71224-1/nixpkgs 6695d3f08f213976b781fa0a3b12f665b1857414
Preparing worktree (detached HEAD 6695d3f08f2)
Updating files: 100% (20037/20037), done.
HEAD is now at 6695d3f08f2 Merge pull request #71200 from Shopify/seb-libgda-mac
$ git merge --no-commit f812f8948bf42ecb860ccb3c5b2968bf342a435e
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --max-jobs 4 --option build-use-sandbox true -f /home/multun/.cache/nix-review/pr-71224-1/build.nix
building '/nix/store/32bv0i159s4607wrfhqq55xyjlm51y3h-prototool-1.9.0-go-modules.drv'...
hash mismatch in fixed-output derivation '/nix/store/0qha3qmr9rjzhvpyhi2ww5r3q7fl7bbp-prototool-1.9.0-go-modules':
  wanted: sha256:1y3gy8ya37zp8kpyic4kslgwfmjkm31iq1j8q4k3sbyz0pr1ljb3
  got:    sha256:0n4bi78ih2lla4xxy7m3bg1nq64qc84jfg5kxsdw186rxivk7jmm
[...]
```

Another run gives
```
hash mismatch in fixed-output derivation '/nix/store/gzs0pggdgg70aipxw6ms2cd3arrqrvaw-prototool-1.9.0-go-modules':
  wanted: sha256:1y3gy8ya37zp8kpyic4kslgwfmjkm31iq1j8q4k3sbyz0pr1ljb3
  got:    sha256:1l6j3ixn667xv8y2kwps9y7li6hl9d4x90pdjjcxa1gly5plxff7
```

It looks like each run outputs a different hash.
