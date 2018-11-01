From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Thu, 01 Nov 2018 10:02:06 +0000
Message-ID: <48378.c434992119@nixpkgs.nixlore.dev>
In-Reply-To: <48378@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#issuecomment-434992119
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
 with import <nixpkgs> {};
  (nixos {
    fileSystems."/" = {
      device = "/dev/mmcblk1p2";
      fsType = "ext4";
    };
    boot.loader.grub.enable = true;
    boot.loader.grub.zfsSupport = lib.mkForce false;
    boot.loader.grub.devices = ["/dev/sda"];
  }).toplevel
```
and
```
NIXPKGS_CONFIG= NIX_PATH=nixpkgs=/home/joerg/git/nixpkgs nix-build foo.nix
```
evaluate to the same.
