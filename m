From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: Add option to save passphrases.
Date: Sun, 07 Jul 2019 08:18:35 +0000
Message-ID: <64374.c508980737@nixpkgs.nixlore.dev>
In-Reply-To: <64374@nixpkgs.nixlore.dev>
References: <64374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64374#issuecomment-508980737
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That one temporarily saves the passphrase and automatically tries to reuse it for the next LUKS device opened from the initrd. That allows opening multiple LUKS devices **in the initrd** while typing only one passphrase.

What I need is to open just one device in the initrd (where the root filesystem is), and open another device automatically **during the systemd boot**. That other device does not need to be opened in the initrd; configuring it to be opened in the initrd would prevent me from booting if the device does not work, would also increase the boot time a little (since it is not done in parallel).

This patch makes it possible for the initrd to save the passphrase so that it can be used later (after the initrd is done) to open another device. To do that I added a systemd service like this:

```
systemd.services.cryptsetup-crypt-disk = let
  name = "crypt-disk";
  device = "/dev/disk/by-uuid/xxx";
  keyFile = "/run/initrd-saved-passphrases/luks-crypt-ssd";
in {
  description = "Open LUKS volume ${name}";
  requires = [ "${utils.escapeSystemdPath device}.device" ];
  after = [ "${utils.escapeSystemdPath device}.device" ];
  # I use ZFS so this is a dependency of the service that imports the pool.
  # Otherwise it would be a dependency of mount units directly.
  before = [ "zfs-import-zfs-disk.service" ];
  requiredBy = [ "zfs-import-zfs-disk.service" ];
  unitConfig.DefaultDependencies = "no";
  serviceConfig = {
    Type = "oneshot";
    RemainAfterExit = true;
    ExecStart = "${pkgs.cryptsetup}/bin/cryptsetup luksOpen ${device} ${name} --key-file ${keyFile}";
  };
};
```
