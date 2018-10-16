From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Tue, 16 Oct 2018 13:14:18 +0000
Message-ID: <48337.c430232380@nixpkgs.nixlore.dev>
In-Reply-To: <48337@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#issuecomment-430232380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48337&attempt_id=3be14422-d73a-4a2c-bfdc-10f2f6b2b483)

Attempted: nginx

Partial log (click to expand)
```
test -d '/nix/store/3hlqw53imrs5l7v34gj4i6f0xi2sjq09-nginx-1.14.0/logs' \
        || mkdir -p '/nix/store/3hlqw53imrs5l7v34gj4i6f0xi2sjq09-nginx-1.14.0/logs'
make[1]: Leaving directory '/build/nginx-1.14.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3hlqw53imrs5l7v34gj4i6f0xi2sjq09-nginx-1.14.0
shrinking /nix/store/3hlqw53imrs5l7v34gj4i6f0xi2sjq09-nginx-1.14.0/bin/nginx
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3hlqw53imrs5l7v34gj4i6f0xi2sjq09-nginx-1.14.0/bin
patching script interpreter paths in /nix/store/3hlqw53imrs5l7v34gj4i6f0xi2sjq09-nginx-1.14.0
checking for references to /build in /nix/store/3hlqw53imrs5l7v34gj4i6f0xi2sjq09-nginx-1.14.0...
```
