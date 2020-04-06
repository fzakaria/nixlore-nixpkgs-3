From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] effitask: init at 1.4.0
Date: Mon, 06 Apr 2020 18:24:03 +0000
Message-ID: <84291.c609959850@nixpkgs.nixlore.dev>
In-Reply-To: <84291@nixpkgs.nixlore.dev>
References: <84291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84291#issuecomment-609959850
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a hash-mismatch when trying to build:
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/phoenix/.cache/nixpkgs-review/pr-84291/build.nix
hash mismatch in fixed-output derivation '/nix/store/vnb83xkhpmafcigva15javzw0f90j6nb-effitask-1.4.0-vendor.tar.gz':
  wanted: sha256:1crp43577k6ggywmdrphnfa8q353shj7746q07bv2vgbj84qqnqn
  got:    sha256:0dvmp23kny6rlv6c0mfyy3cmz1bi5wcm1mxps4z67lym5kxfd362
cannot build derivation '/nix/store/6qlm90gfg48b1nlkd9d0c0f2xpv1rxa3-effitask-1.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fyr7p1l5ch6mvyi9znnl266xga367il4-env.drv': 1 dependencies couldn't be built
[1 built (1 failed), 132 copied (1454.1 MiB), 395.2 MiB DL]
error: build of '/nix/store/fyr7p1l5ch6mvyi9znnl266xga367il4-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/84291
1 package failed to build:
effitask
```
