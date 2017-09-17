From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LUKS single-password unlock
Date: Sun, 17 Sep 2017 00:11:34 +0000
Message-ID: <24386.c330002928@nixpkgs.nixlore.dev>
In-Reply-To: <24386@nixpkgs.nixlore.dev>
References: <24386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24386#issuecomment-330002928
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai @mickours you might be able to do something like this:

```
boot.initrd.luks.devices = [
  {
    name = "root";
    device = "/dev/disk/by-uuid/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx";
  }
  {
    name = "crypto_zfs_00";
    device = "/dev/disk/by-uuid/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx";
    keyFile = "/mnt-root/root/tank.keyfile";
  }
  {
    name = "crypto_zfs_01";
    device = "/dev/disk/by-uuid/xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx";
    keyFile = "/mnt-root/root/tank.keyfile";
  }
];

systemd.generator-packages = [
  pkgs.systemd-cryptsetup-generator
];

environment.etc = {
  "crypttab" = {
    enable = true;
    text = ''
      crypto_zfs_00 UUID=xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx /mnt-root/root/tank.keyfile luks
      crypto_zfs_01 UUID=xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx /mnt-root/root/tank.keyfile luks
    '';
  };
};
```

I only realised that `/mnt-root` was a thing after reading this: https://github.com/NixOS/nixpkgs/pull/29343
