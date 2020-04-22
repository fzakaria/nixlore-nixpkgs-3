From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86plus: 5.0.1-coreboot-002 -> 5.31b
Date: Wed, 22 Apr 2020 20:52:03 +0000
Message-ID: <85790.c618034022@nixpkgs.nixlore.dev>
In-Reply-To: <85790@nixpkgs.nixlore.dev>
References: <85790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85790#issuecomment-618034022
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How is the current version broken? Testing it in a vm like this:
```
nix-build nixos --arg configuration '{ boot.loader.grub.memtest86.enable = true; }' -A vmWithBootLoader
./result/bin/run-nixos-vm
```
works for me.
