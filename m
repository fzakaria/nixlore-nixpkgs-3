From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpiboot: relax platforms
Date: Tue, 15 Dec 2026 18:49:59 +0000
Message-ID: <599226.c7746088326@nixpkgs.nixlore.dev>
In-Reply-To: <599226@nixpkgs.nixlore.dev>
References: <599226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599226#issuecomment-7746088326
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess more fixes are needed to also fix cross-compilation?

```
build flags: SHELL=/nix/store/0pyz2yqh3dicxn8sgiqgbvp052rxm42h-bash-5.3p20/bin/bash INSTALL_PREFIX=\$\(out\)
aarch64-unknown-linux-gnu-gcc -Wall -Wextra -g -o bin2c bin2c.c
./bin2c msd/bootcode.bin msd/bootcode.h
/nix/store/0pyz2yqh3dicxn8sgiqgbvp052rxm42h-bash-5.3p20/bin/bash: line 1: ./bin2c: cannot execute binary file: Exec format error
```
