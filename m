From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordgrinder: Fix darwin build
Date: Tue, 09 Jan 2018 17:22:35 +0000
Message-ID: <33512.c356353439@nixpkgs.nixlore.dev>
In-Reply-To: <33512@nixpkgs.nixlore.dev>
References: <33512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33512#issuecomment-356353439
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure comes from trying to wrap the non-existent `xwordgrinder` binary:

```
installing
install flags: install SHELL=/nix/store/hgsbnqhg7zr5vbjazb250ac4wnj3cfhy-bash-4.4-p12/bin/bash PREFIX=\$\(out\) LUA_INCLUDE=/nix/store/wmi94jfnhwg02w9rpp2jkmm5a7rwam8d-lua-5.2.3/include LUA_LIB=/nix/store/wmi94jfnhwg02w9rpp2jkmm5a7rwam8d-lua-5.2.3/lib/liblua.so
[1/3] install -m 644 bin/wordgrinder.1 /nix/store/00a6lcc6hxhvb4xxn73y62iyrd4kj4g5-wordgrinder-0.7.1/share/man/man1/wordgrinder.1
[2/3] install -m 644 README.wg /nix/store/00a6lcc6hxhvb4xxn73y62iyrd4kj4g5-wordgrinder-0.7.1/share/doc/wordgrinder/README.wg
[3/3] install -m 755 bin/wordgrinder-builtin-curses-release-stripped /nix/store/00a6lcc6hxhvb4xxn73y62iyrd4kj4g5-wordgrinder-0.7.1/bin/wordgrinder

Builder called die: Cannot wrap '/nix/store/00a6lcc6hxhvb4xxn73y62iyrd4kj4g5-wordgrinder-0.7.1/bin/xwordgrinder' because it is not an executable file
```
