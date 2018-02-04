From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with error: path '/nix/store/gy4yv67gv3j6in0lalw37j353zdmfcwm-nix-1.11.16' is not valid
Date: Sun, 04 Feb 2018 17:56:08 +0000
Message-ID: <33990.c362925791@nixpkgs.nixlore.dev>
In-Reply-To: <33990@nixpkgs.nixlore.dev>
References: <33990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33990#issuecomment-362925791
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this error as well, when trying to use nixos-install from a recent git checkout:
`error: path ‘/nix/store/xryr9g56h8yjddp89d6dw12anyb4ch7c-nix-1.10’ is not valid` 

I can reproduce this with `nixos-install --root /tmp/sys` with the config:
```nix
{ config, pkgs, ... }: {
  boot.isContainer = true;
  boot.loader.grub.enable = false;
  networking.hostId = "cafebabe";
  system.stateVersion = "18.03";
}
```
cc @copumpkin
