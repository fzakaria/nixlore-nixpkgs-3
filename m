From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd ssh: cp: cannot stat '/etc/secrets/initrd/ssh_host_ed25519_key': No such file or directory
Date: Tue, 16 Jun 2020 19:26:19 +0000
Message-ID: <84976.c644966884@nixpkgs.nixlore.dev>
In-Reply-To: <84976@nixpkgs.nixlore.dev>
References: <84976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84976#issuecomment-644966884
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use:

```
  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.cleanTmpDir = true;

  boot.initrd.network = {
      enable = true;
      ssh = {
          enable = true;
          port = 2222;
          hostKeys = [ /root/ssh_host_ed_25519_key ];
          authorizedKeys = [ "${mySecrets.auth_ssh_key1}" "${mySecrets.auth_ssh_key2}" ];      };
      postCommands = ''
          echo "zfs load-key -a; killall zfs" >> /root/.profile
      '';
  };
  boot.initrd.kernelModules = [ "e1000e" "r8169" ];
  boot.initrd.postDeviceCommands = lib.mkAfter ''
    zfs rollback -r tankTest/encZFS/v/:rootfs@blank
  '';
```

and on non-EFI

```
    # Use the GRUB 2 boot loader.
    boot.loader.grub.enable = true;
    boot.loader.grub.version = 2;
    # Define on which hard drive you want to install Grub.
    boot.loader.grub.devices = [
        "/dev/disk/by-id/ata-WDC_WD40EFRX-68WT0N0_WD-WCC4E4UPT1LH"
        "/dev/disk/by-id/ata-WDC_WD40EFRX-68WT0N0_WD-WCC4E0884719"
    ]; # or "nodev" for efi only

    boot.initrd.network = {
        enable = true;
        ssh = {
            enable = true;
            port = 2222; 
            hostKeys = [ /root/ssh_host_ed_25519_key ];
            authorizedKeys = [ "${mySecrets.auth_ssh_key1}" "${mySecrets.auth_ssh_key2}" ];
        };
        postCommands = ''
            zpool import tankMedia
            echo "zfs load-key -a; killall zfs" >> /root/.profile
        '';
    };
    boot.initrd.kernelModules = [ "e1000e" ];
```
