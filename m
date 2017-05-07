From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS unstable fails to build warlock
Date: Sun, 07 May 2017 16:29:46 +0000
Message-ID: <25470.c299717575@nixpkgs.nixlore.dev>
In-Reply-To: <25470@nixpkgs.nixlore.dev>
References: <25470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25470#issuecomment-299717575
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still getting that error in unstable. You're sure it's fixed?

```
root@subi:~# date
Son Mai  7 18:29:16 CEST 2017
root@subi:~# nixos-rebuild switch --upgrade
downloading Nix expressions from ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.09pre106916.c5badb123a/nixexprs.tar.xz’...
downloading ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/unstable/nixos-17.09pre106916.c5badb123a/nixexprs.tar.xz’... [0/0 KiB, 0.0 KiB/s]
unpacking channels...
building Nix...
building the system configuration...
error: Package ‘python2.7-os-testr-0.4.2’ in ‘/nix/store/zaphjxhxnrx2cncmbmpaacqv4w503cgf-nixos-17.09pre106916.c5badb123a/nixos/pkgs/development/interpreters/python/mk-python-derivation.nix:56’ is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use ‘--show-trace’ to show detailed location information)
root@subi:~#
```
