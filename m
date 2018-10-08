From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add option for silent boot
Date: Mon, 08 Oct 2018 11:22:42 +0000
Message-ID: <32555.c427798446@nixpkgs.nixlore.dev>
In-Reply-To: <32555@nixpkgs.nixlore.dev>
References: <32555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32555#issuecomment-427798446
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Theses messages come from [/nixos/modules/system/boot/stage-1-init.sh](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1-init.sh) and  [/nixos/modules/system/boot/stage-2-init.sh](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-2-init.sh). So it'll show up even with:
``` nix
  boot.kernelParams = [ "quiet" ];
  boot.consoleLogLevel = 0;
```

We probably need to patch those scripts to not use `echo` but a logging function where the verbosity can be controlled.
