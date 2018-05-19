From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5.1: fix broken source fetch
Date: Sat, 19 May 2018 15:25:13 +0000
Message-ID: <40748.c390412239@nixpkgs.nixlore.dev>
In-Reply-To: <40748@nixpkgs.nixlore.dev>
References: <40748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40748#issuecomment-390412239
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40748&attempt_id=045d2aec-d1e6-47e4-9453-0d88b0a1102b)

Attempted: lua5_1

Partial log (click to expand)
```
cd src && cp -d liblua.5.1.5.dylib /nix/store/q3vw2sx959alnsh8bl467sf3xnj49qp4-lua-5.1.5/lib
cd doc && cp -d lua.1 luac.1 /nix/store/q3vw2sx959alnsh8bl467sf3xnj49qp4-lua-5.1.5/share/man/man1
ln -s -f liblua.5.1.5.dylib /nix/store/q3vw2sx959alnsh8bl467sf3xnj49qp4-lua-5.1.5/lib/liblua.5.1.dylib
ln -s -f liblua.5.1.dylib /nix/store/q3vw2sx959alnsh8bl467sf3xnj49qp4-lua-5.1.5/lib/liblua.dylib
post-installation fixup
gzipping man pages under /nix/store/q3vw2sx959alnsh8bl467sf3xnj49qp4-lua-5.1.5/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/q3vw2sx959alnsh8bl467sf3xnj49qp4-lua-5.1.5/lib  /nix/store/q3vw2sx959alnsh8bl467sf3xnj49qp4-lua-5.1.5/bin
patching script interpreter paths in /nix/store/q3vw2sx959alnsh8bl467sf3xnj49qp4-lua-5.1.5
/nix/store/q3vw2sx959alnsh8bl467sf3xnj49qp4-lua-5.1.5
```
