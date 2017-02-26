From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd lacks crypto module?
Date: Sun, 26 Feb 2017 09:21:21 +0000
Message-ID: <23166.c282543427@nixpkgs.nixlore.dev>
In-Reply-To: <23166@nixpkgs.nixlore.dev>
References: <23166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23166#issuecomment-282543427
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Yes, here's my filesystem configuration:

```nix
  boot.kernelParams = [
    "cryptodisk=/dev/sda1"
  ];

  boot.initrd.luks.devices = [ 
    { device = "/dev/sda2"; name = "nixos-root"; }
    { device = "/dev/sda3"; name = "nixos-home"; }
  ];

  fileSystems."/boot" = {
    mountPoint = "/boot";
    device = "/dev/sda1";
    fsType = "vfat";
  };

  fileSystems."/" = {
    device = "/dev/mapper/nixos-root";
    fsType = "ext4";
  };

  fileSystems."/home" = {
    device = "/dev/mapper/nixos-home";
    fsType = "ext4";
  };

```

It did **not** change between 4.9 and 4.10, though.
