From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nginx: if root is in Nix store, use path's hash as ETag
Date: Sat, 13 Oct 2018 22:09:18 +0000
Message-ID: <48337.c429579333@nixpkgs.nixlore.dev>
In-Reply-To: <48337@nixpkgs.nixlore.dev>
References: <48337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48337#issuecomment-429579333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48337&attempt_id=f6a7f006-23d6-472f-855e-fcd32f361139)

Attempted: nginx

Partial log (click to expand)
```
test -d '/nix/store/r4bzjgc4y1k1f27p2g4a3660pydg6m11-nginx-1.14.0/logs' \
        || mkdir -p '/nix/store/r4bzjgc4y1k1f27p2g4a3660pydg6m11-nginx-1.14.0/logs'
make[1]: Leaving directory '/build/nginx-1.14.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r4bzjgc4y1k1f27p2g4a3660pydg6m11-nginx-1.14.0
shrinking /nix/store/r4bzjgc4y1k1f27p2g4a3660pydg6m11-nginx-1.14.0/bin/nginx
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r4bzjgc4y1k1f27p2g4a3660pydg6m11-nginx-1.14.0/bin
patching script interpreter paths in /nix/store/r4bzjgc4y1k1f27p2g4a3660pydg6m11-nginx-1.14.0
checking for references to /build in /nix/store/r4bzjgc4y1k1f27p2g4a3660pydg6m11-nginx-1.14.0...
```
