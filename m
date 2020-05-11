From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lite: init at 1.03
Date: Mon, 11 May 2020 09:43:57 +0000
Message-ID: <87589.c626594293@nixpkgs.nixlore.dev>
In-Reply-To: <87589@nixpkgs.nixlore.dev>
References: <87589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87589#issuecomment-626594293
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got an error running it on NixOS:
```
❯ git rev-parse --short HEAD
65e441dc63c
❯ $(nix-build -A lite --builders "")/bin/lite
Error: [string "local core..."]:7: module 'core' not found:
	no field package.preload['core']
	no file '/nix/store/2w58n6psn9ax6qiyin18ix9xljdnlg11-lite-1.03/bin/data/core/init.lua'
	no file '/nix/store/2w58n6psn9ax6qiyin18ix9xljdnlg11-lite-1.03/bin/data/core.lua'
	no file '/usr/local/share/lua/5.2/core.lua'
	no file '/usr/local/share/lua/5.2/core/init.lua'
	no file '/usr/local/lib/lua/5.2/core.lua'
	no file '/usr/local/lib/lua/5.2/core/init.lua'
	no file './core.lua'
	no file '/usr/local/lib/lua/5.2/core.so'
	no file '/usr/local/lib/lua/5.2/loadall.so'
	no file './core.so'
stack traceback:
	[C]: in function 'require'
	[string "local core..."]:7: in function <[string "local core..."]:2>
	[C]: in function 'xpcall'
	[string "local core..."]:2: in main chunk
```
