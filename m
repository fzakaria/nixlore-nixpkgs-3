From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_3: 5.3.4 -> 5.3.5
Date: Tue, 17 Jul 2018 01:49:39 +0000
Message-ID: <43643.c405433503@nixpkgs.nixlore.dev>
In-Reply-To: <43643@nixpkgs.nixlore.dev>
References: <43643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43643#issuecomment-405433503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43643&attempt_id=cc86f4cd-0b58-4dd1-af58-45ae6706b630)

Attempted: lua5_3_compat

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsMusl.lua5_3, pkgsMusl.lua5_3_compat

Partial log (click to expand)
```
cd src && cp -d liblua.5.3.5.dylib /nix/store/wpnygdav3grpfk5jx1lbh48bd4ingkcc-lua-5.3.5/lib
cd doc && cp -d lua.1 luac.1 /nix/store/wpnygdav3grpfk5jx1lbh48bd4ingkcc-lua-5.3.5/share/man/man1
ln -s -f liblua.5.3.5.dylib /nix/store/wpnygdav3grpfk5jx1lbh48bd4ingkcc-lua-5.3.5/lib/liblua.5.3.dylib
ln -s -f liblua.5.3.dylib /nix/store/wpnygdav3grpfk5jx1lbh48bd4ingkcc-lua-5.3.5/lib/liblua.dylib
post-installation fixup
gzipping man pages under /nix/store/wpnygdav3grpfk5jx1lbh48bd4ingkcc-lua-5.3.5/share/man/
strip is /nix/store/qvj6bdvy7vdaxi3my0nq8ghf14njh8wk-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wpnygdav3grpfk5jx1lbh48bd4ingkcc-lua-5.3.5/lib  /nix/store/wpnygdav3grpfk5jx1lbh48bd4ingkcc-lua-5.3.5/bin
patching script interpreter paths in /nix/store/wpnygdav3grpfk5jx1lbh48bd4ingkcc-lua-5.3.5
/nix/store/wpnygdav3grpfk5jx1lbh48bd4ingkcc-lua-5.3.5
```
