From: "AbigailBuccaneer" <AbigailBuccaneer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quvi: can't find binary module 'socket.core' from luasockets
Date: Sun, 24 Jun 2018 18:31:14 +0000
Message-ID: <20268.c399777219@nixpkgs.nixlore.dev>
In-Reply-To: <20268@nixpkgs.nixlore.dev>
References: <20268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20268#issuecomment-399777219
X-GitHub-Login: AbigailBuccaneer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is still reproducible:

```
$ nix-shell --pure -p quvi --command "quvi get 'https://www.youtube.com/watch?v=QvH5qU1qBXY'"
** (get:11121): CRITICAL **: 19:29:43.085: [_chk_script_ident] ...plh3hraj9-lua5.1-socket-3.0-rc1/share/lua/5.1/socket.lua:12: module 'socket.core' not found:
	no field package.preload['socket.core']
	no file '/nix/store/p9lzb23ghmgbh7z1p36ij9rplh3hraj9-lua5.1-socket-3.0-rc1/share/lua/5.1/socket/core.lua'
	no file '/nix/store/l3qhc0h7zqyxf4rgnnsck0dbnsjj6yjp-quvi-scripts-0.9.20131130/share/libquvi-scripts/0.9/common/socket/core.lua'
	no file '/usr/lib/lua/5.2/socket/core.so'
	no file '/usr/lib/lua/5.2/loadall.so'
	no file './socket/core.so'
	no file '/usr/lib/lua/5.2/socket.so'
	no file '/usr/lib/lua/5.2/loadall.so'
	no file './socket.so'
error: while initializing libquvi: Could not find any subtitle scripts in the path
```

### Technical details

* System: Ubuntu 18.04 LTS
* Nix version: nix-env (Nix) 2.0.4
* Nixpkgs version: "18.09pre143776.db0da282c37"
