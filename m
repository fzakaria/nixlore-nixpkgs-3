From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot create bootable config with systemd-boot and ZFS
Date: Fri, 31 Mar 2017 05:41:10 +0000
Message-ID: <24495.c290621329@nixpkgs.nixlore.dev>
In-Reply-To: <24495@nixpkgs.nixlore.dev>
References: <24495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24495#issuecomment-290621329
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What are you doing with ```c74d-params.ZFS.enable "zfs"```?

Also, why are you using both grub and systemd-boot with this?

```
  boot.loader = {
    efi = {
      canTouchEfiVariables = config.boot.loader.systemd-boot.enable;
    };
    grub = {
      enable = config.c74d-params.firmware.type == "BIOS";
      zfsSupport = config.c74d-params.ZFS.enable;
    };
    systemd-boot = {
      enable = config.c74d-params.firmware.type == "EFI";
    };
  };
```

---

I am doing my install from a [chroot](https://nixos.org/wiki/How_to_install_NixOS_from_Linux) so maybe that's the issue... I'll give it a shot from the live iso and see if that helps.
