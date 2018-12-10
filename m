From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwupd doesn't work for EFI updates
Date: Mon, 10 Dec 2018 21:19:23 +0000
Message-ID: <39386.c445977362@nixpkgs.nixlore.dev>
In-Reply-To: <39386@nixpkgs.nixlore.dev>
References: <39386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39386#issuecomment-445977362
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't know I was using `efivar`, is it a dependency of fwupd?

The only thing mentioning efi in my config is this place, I think this is my relevant config:
```
  boot = {
    # Use the systemd-boot EFI boot loader.
    loader.systemd-boot.enable = true;
    loader.efi.canTouchEfiVariables = true;
    # Use the newer but stable kernel packages.
    kernelPackages = pkgs.linuxPackages_latest;

    # Kernel modules:
    kernelModules = [
      "fuse"
    ];
    blacklistedKernelModules = [
      "fbcon"
      "noveau"
      "bbswitch"
    ];
  };

  # Update support for firmware.
  services.fwupd.enable = true;
```

Does the `loader.efi.canTouchEfiVariables` enable efivar? Thanks for the feedback.
