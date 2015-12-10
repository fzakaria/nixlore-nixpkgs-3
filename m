From: "Bevaz" <Bevaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: create symlinks to gcc lib & include in ccache-links directory
Date: Thu, 10 Dec 2015 04:24:00 +0000
Message-ID: <11566.c163484529@nixpkgs.nixlore.dev>
In-Reply-To: <11566@nixpkgs.nixlore.dev>
References: <11566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11566#issuecomment-163484529
X-GitHub-Login: Bevaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't know how much that matters but --hide is not going to work on BSD platforms.

`ls` from stdenv is used in this place instead of native one:
``` bash
~$ nix-shell "<nixpkgs>" -A ccache

[nix-shell:~]$ which ls 
/nix/store/p48nbf29nkv54vbvwqfqccwym58zf6bb-coreutils-8.24/bin/ls

[nix-shell:~]$ ls --help | grep hide                                                                                                                                                                                                  
      --hide=PATTERN         do not list implied entries matching shell PATTERN
```
