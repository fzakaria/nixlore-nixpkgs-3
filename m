From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmrconfig: 2018-11-07 -> 1.0
Date: Mon, 03 Dec 2018 18:27:34 +0000
Message-ID: <51452.c443815725@nixpkgs.nixlore.dev>
In-Reply-To: <51452@nixpkgs.nixlore.dev>
References: <51452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51452#issuecomment-443815725
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version is not displayed correctly:
```shell
$ ./result/bin/dmrconfig
DMR Config, Version ., Copyright (C) 2018 Serge Vakulenko KK6ABQ
```

The Makefile should probably be patched to set VERSION and GITCOUNT manually and not try to use git.
It would also remove the multiple errors in the build logs
```
/nix/store/az8gqspcfqr3fdhkscz60qhjnxdh5ggs-bash-4.4-p23/bin/bash: git: command not found
```
