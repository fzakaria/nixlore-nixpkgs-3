From: "ninegua" <ninegua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Wed, 08 Feb 2017 03:21:24 +0000
Message-ID: <22241.c278218298@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-278218298
X-GitHub-Login: ninegua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having problem using this with an AMD RX 470 card on 64-bit Linux. Here is what I did:

1. add `services.xserver.videoDrivers = [ "amdgpu-pro" "modesetting" ];` to `/etc/nixos/configurations.nix`.

2. rebuild nixos:
```
nix-channel --add https://nixos.org/channels/nixpkgs-unstable
nix-channel --update
nixos-rebuild switch -I nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixpkgs
```
However I get a kernel panic after reboot, right at the point where kernel tries to load amdgpu module. Did I do something wrong? Do I need to blacklist some kernel module or something? Any help is greatly appreciated!
