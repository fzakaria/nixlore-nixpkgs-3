From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rspamd: 1.6.6 -> 1.7.4
Date: Mon, 02 Jul 2018 03:30:04 +0000
Message-ID: <42858.c401662255@nixpkgs.nixlore.dev>
In-Reply-To: <42858@nixpkgs.nixlore.dev>
References: <42858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42858#issuecomment-401662255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42858&attempt_id=b3653256-d13b-4461-85c1-10fb07f42abc)

Attempted: rspamd

Partial log (click to expand)
```
/build/source/src/libserver/fuzzy_backend_redis.c:1362:15: warning: 'cmd' may be used uninitialized in this function [-Wmaybe-uninitialized]
  session->cmd = cmd;
  ~~~~~~~~~~~~~^~~~~
make[1]: *** [CMakeFiles/Makefile2:1545: src/CMakeFiles/rspamd-server.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 85%] Linking C shared library libTH.so
[ 85%] Built target TH
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/i984m3r9k5bxpv8ms69x5a5gilzf1na3-rspamd-1.7.4.drv' failed with exit code 2
error: build of '/nix/store/i984m3r9k5bxpv8ms69x5a5gilzf1na3-rspamd-1.7.4.drv' failed
```
