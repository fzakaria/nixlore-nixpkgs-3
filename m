From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Tue, 16 Oct 2018 13:38:59 +0000
Message-ID: <48337.c430240860@nixpkgs.nixlore.dev>
In-Reply-To: <48337@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#issuecomment-430240860
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48337&attempt_id=ecb0efbe-1154-46cf-af9c-09c6ae105174)

Attempted: nginx

Partial log (click to expand)
```
        || mkdir -p '/nix/store/cpq2ca2652p6icr2xxprlk49qqgnqj8d-nginx-1.14.0/logs'
test -d '/nix/store/cpq2ca2652p6icr2xxprlk49qqgnqj8d-nginx-1.14.0/html' \
        || cp -R html '/nix/store/cpq2ca2652p6icr2xxprlk49qqgnqj8d-nginx-1.14.0'
test -d '/nix/store/cpq2ca2652p6icr2xxprlk49qqgnqj8d-nginx-1.14.0/logs' \
        || mkdir -p '/nix/store/cpq2ca2652p6icr2xxprlk49qqgnqj8d-nginx-1.14.0/logs'
make[1]: Leaving directory '/private/tmp/nix-build-nginx-1.14.0.drv-0/nginx-1.14.0'
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cpq2ca2652p6icr2xxprlk49qqgnqj8d-nginx-1.14.0/bin
patching script interpreter paths in /nix/store/cpq2ca2652p6icr2xxprlk49qqgnqj8d-nginx-1.14.0
```
