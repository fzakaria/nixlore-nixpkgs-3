From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "How to install NixOS from Linux" instructions don't work
Date: Fri, 15 Apr 2016 06:04:56 +0000
Message-ID: <14680.c210299657@nixpkgs.nixlore.dev>
In-Reply-To: <14680@nixpkgs.nixlore.dev>
References: <14680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14680#issuecomment-210299657
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does work.

```
% mkdir nixos-iso
% mount -o loop nixos.iso nixos-iso 
% targetRoot=/mnt
% mkdir -p $targetRoot/nix
% unsquashfs -d $targetRoot/nix/store nixos-iso/nix-store.squashfs '*'
% cd $targetRoot
% chroot . nix/store/*-nixos-system-*/init
```

EDIT: fixed typo
