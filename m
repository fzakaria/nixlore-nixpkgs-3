From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Non broken fetchcargo
Date: Tue, 11 Sep 2018 23:07:12 +0000
Message-ID: <46362.c420455962@nixpkgs.nixlore.dev>
In-Reply-To: <46362@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362#issuecomment-420455962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46362&attempt_id=62d7b3b3-55f0-4a74-b4f0-898100053dc0)

Attempted: fd

Partial log (click to expand)
```
(cd perl/build/lib && tar cf - .) | \
(cd '/nix/store/slqgvaj54rls5sgsvsq6q5040zkn8fma-git-2.18.0/lib/perl5/site_perl/5.28.0' && umask 022 && tar xof -)
tar: Skipping to next header
tar: Exiting with failure status due to previous errors
make: *** [Makefile:2733: install] Error 2
builder for '/nix/store/819b6207zpq9zigp3rii0lrvvngicl84-git-2.18.0.drv' failed with exit code 2
cannot build derivation '/nix/store/7vgqhdlcx5sgic3w1d7a7si4wz8k1m6q-rustc-1.27.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3y74nvymh7b0n0vbqcdcsjna4h2yd5jx-cargo-1.27.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jwx0h9p1h7biaci6dj3vmb2h9p0rvhiq-fd-7.1.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/jwx0h9p1h7biaci6dj3vmb2h9p0rvhiq-fd-7.1.0.drv' failed
```
