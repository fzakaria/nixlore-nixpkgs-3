From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordgrinder: init at 0.6
Date: Tue, 17 Jan 2017 11:45:49 +0000
Message-ID: <20607.c273117983@nixpkgs.nixlore.dev>
In-Reply-To: <20607@nixpkgs.nixlore.dev>
References: <20607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20607#issuecomment-273117983
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backtrace, for the lazy:

```
[...]
CC .obj/lj_n/debug/src/c/lfs/lfs.o
LINK bin/wordgrinder-debug
TEST tests/apply-markup.lua
Lua error: [string "src/lua/_prologue.lua"]:54: read from undefined local 'loadstring'
stack traceback:
        [C]: in function 'error'
        [string "src/lua/_prologue.lua"]:54: in function '__index'
        [string "src/lua/xpattern.lua"]:27: in main chunk
make: *** [Makefile:470: .obj/lj_n/tests/apply-markup.lua.passed] Error 1
builder for ‘/nix/store/0pr46jf98ra525np4l9rrjwyvm5lsgj0-wordgrinder-2016-11-29.drv’ failed with exit code 2
error: build of ‘/nix/store/0pr46jf98ra525np4l9rrjwyvm5lsgj0-wordgrinder-2016-11-29.drv’ failed
```
