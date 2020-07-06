From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub: Add `boot.loader.grub.extraGrubInstallArgs` option
Date: Mon, 06 Jul 2020 20:53:43 +0000
Message-ID: <85895.c654459724@nixpkgs.nixlore.dev>
In-Reply-To: <85895@nixpkgs.nixlore.dev>
References: <85895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85895#issuecomment-654459724
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of these very recent changes in the Grub module has caused the following error on every host I deployed:
```
Can't use an undefined value as an ARRAY reference at /nix/store/a32rgs0n0vnk95lkb8d7wcywd0svjb6k-install-grub.pl line 642, <FILE> line 5.
```
The state file contains the following:
```
grub
2.04
no
/dev/sda
/boot

```
