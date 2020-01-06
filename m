From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gbdk-n: init at unstable-2019-03-14
Date: Mon, 06 Jan 2020 05:24:19 +0000
Message-ID: <61709.r338472299@nixpkgs.nixlore.dev>
In-Reply-To: <61709@nixpkgs.nixlore.dev>
References: <61709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61709#pullrequestreview-338472299
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please fix build. When I run `nix-review pr 61709` I get this build failure
```
builder for '/nix/store/sq8zy8wwvk6yh95mkrf5v4iyz5bl8p0p-gbdk-n-unstable-2019-03-14.drv' failed with exit code 2; last 10 log lines:
  bin/gbdk-n-assemble.sh ./obj/sgb.rel ./libc/sgb.s
  + sdasgb -plosgff -Ilibc ./obj/sgb.rel ./libc/sgb.s
  bin/gbdk-n-assemble.sh ./obj/crt0.rel ./libc/crt0.s
  + sdasgb -plosgff -Ilibc ./obj/crt0.rel ./libc/crt0.s
  mkdir -p ./lib
  cp ./obj/crt0.rel ./lib/
  ls ./obj/*.rel > ./obj/rels.txt
  sdcclib -l ./lib/gb.lib ./obj/rels.txt	
  /nix/store/j78ycszn9vgn0khl0lcpbd087x2mmr66-bash-4.4-p23/bin/bash: sdcclib: command not found
  make: *** [Makefile:13: lib/gb.lib] Error 127
```
