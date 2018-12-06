From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extlinux-conf: fix cross compilation
Date: Thu, 06 Dec 2018 01:06:22 +0000
Message-ID: <51600.c444710273@nixpkgs.nixlore.dev>
In-Reply-To: <51600@nixpkgs.nixlore.dev>
References: <51600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51600#issuecomment-444710273
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you instead override pkgs here:

https://github.com/NixOS/nixpkgs/blob/f17dd04f12a6eccdf613968efca38cfd0edfd2c0/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix#L11

So that 

```
builder = import ./extlinux-conf-builder.nix { pkgs = pkgs.buildPackages; };
```
