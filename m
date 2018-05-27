From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Imperative containers broken on 18.03/nixos-unstable
Date: Sun, 27 May 2018 11:42:50 +0000
Message-ID: <40355.c392324484@nixpkgs.nixlore.dev>
In-Reply-To: <40355@nixpkgs.nixlore.dev>
References: <40355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40355#issuecomment-392324484
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to be the issue.  the container is running the same nix version, it seems:

```
[arian@nixos:~]$ sudo nixos-container root-login lol3
[sudo] password for arian: 

[root@lol3:~]# nix-build --version
nix-build (Nix) 2.0.2

[root@lol3:~]# nix --version
nix (Nix) 2.0.2

[root@lol3:~]# nix-env --version
error: opening lock file '/nix/var/nix/db/big-lock': Read-only file system

[root@lol3:~]# readlink $(which nix-env)
/nix/store/j4di8j9awar03dfz2c91hd0yrdw427v1-nix-2.0.2/bin/nix-env

```

Interestingly enough, the command `nix-env --version` crashes already
