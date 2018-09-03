From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imv: 2.1.3 -> 3.0.0
Date: Mon, 03 Sep 2018 18:19:15 +0000
Message-ID: <45976.c418172738@nixpkgs.nixlore.dev>
In-Reply-To: <45976@nixpkgs.nixlore.dev>
References: <45976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45976#issuecomment-418172738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45976&attempt_id=e2190b9f-b59f-4520-92a6-7347f50b39ff)

Attempted: imv

Partial log (click to expand)
```
src/navigator.c:275:48: error: no member named 'st_mtim' in 'struct stat'
    if(nav->mtimes[nav->cur_path] != file_info.st_mtim.tv_sec) {
                                     ~~~~~~~~~ ^
src/navigator.c:276:46: error: no member named 'st_mtim' in 'struct stat'
      nav->mtimes[nav->cur_path] = file_info.st_mtim.tv_sec;
                                   ~~~~~~~~~ ^
4 errors generated.
make: *** [Makefile:41: build/navigator.o] Error 1
builder for '/nix/store/z9cxxhjbr80is20isamd859sll8xlgvx-imv-3.0.0.drv' failed with exit code 2
error: build of '/nix/store/z9cxxhjbr80is20isamd859sll8xlgvx-imv-3.0.0.drv' failed
```
