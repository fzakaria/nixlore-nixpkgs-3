From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: 4.4.4 -> 5.3.0
Date: Sun, 07 Oct 2018 07:40:20 +0000
Message-ID: <35213.c427632930@nixpkgs.nixlore.dev>
In-Reply-To: <35213@nixpkgs.nixlore.dev>
References: <35213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35213#issuecomment-427632930
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the updated version from 5.2.0 to 5.3.0. Build succeeds, but nox review fails:

```
error: build of '/nix/store/f8p1b61nwdamwyx9ff897d9ps4i4p8ly-sage-wrapper-8.3.drv', '/nix/store/rjfqbak8b89123zbzwir1ich9pc1yfyb-sage-wrapper-8.3.drv', '/nix/store/s0cwmcvix092b8fh518ck18zv479mnxg-julia-0.6.4.drv' failed
The invocation of "nix-build -A suitesparse -A sageWithDoc -A python36Packages.cvxopt -A python27Packages.cvxopt -A sage -A julia -A suitesparse_4_4 /etc/nixpkgs" failed
```

Probably they fail because of this kind of warnings/errors:
```
WARNING: Error during initialization of module CHOLMOD:
ErrorException("could not load symbol "SuiteSparse_config":
/nix/store/wamgmpfa2lcqd4nmj0j8g99jjb0lnlhn-suitesparse-5.3.0/lib/libsuitesparse.so: undefined symbol: SuiteSparse_config")
```
