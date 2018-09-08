From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: enable parallel building
Date: Sat, 08 Sep 2018 23:39:40 +0000
Message-ID: <46406.c419680123@nixpkgs.nixlore.dev>
In-Reply-To: <46406@nixpkgs.nixlore.dev>
References: <46406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46406#issuecomment-419680123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46406&attempt_id=769f7e6d-d733-4867-b911-86f7269e1734)

Attempted: rustc

Partial log (click to expand)
```
tar: A lone zero block at 9623
install -d -m 755 '/nix/store/k9h9x4b1ncdy205dcx6qq7q9cg18xv60-git-2.18.0/lib/perl5/site_perl/5.28.0'
(cd perl/build/lib && tar cf - .) | \
(cd '/nix/store/k9h9x4b1ncdy205dcx6qq7q9cg18xv60-git-2.18.0/lib/perl5/site_perl/5.28.0' && umask 022 && tar xof -)
tar: Skipping to next header
tar: Exiting with failure status due to previous errors
make: *** [Makefile:2733: install] Error 2
builder for '/nix/store/0c80jp9nlf16f2kywfsy7sfhlh3kgpvl-git-2.18.0.drv' failed with exit code 2
cannot build derivation '/nix/store/k9p6bn9s3h3r241hnrcldi3mz7w8m1bw-rustc-1.27.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/k9p6bn9s3h3r241hnrcldi3mz7w8m1bw-rustc-1.27.0.drv' failed
```
