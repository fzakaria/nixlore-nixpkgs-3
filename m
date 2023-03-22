From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for ZFS Systemd Mount generator
Date: Wed, 22 Mar 2023 12:56:20 +0000
Message-ID: <62644.c1479523469@nixpkgs.nixlore.dev>
In-Reply-To: <62644@nixpkgs.nixlore.dev>
References: <62644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62644#issuecomment-1479523469
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gkleen This is what I have.

```
  systemd.generators."zfs-mount-generator" = "${config.boot.zfs.package}/lib/systemd/system-generator/zfs-mount-generator";
  environment.etc."zfs/zed.d/history_event-zfs-list-cacher.sh".source = "${config.boot.zfs.package}/etc/zfs/zed.d/history_event-zfs-list-cacher.sh";
  systemd.services.zfs-mount.enable = false;

  services.zfs.zed.settings.PATH = lib.mkForce (lib.makeBinPath [
    pkgs.diffutils
    config.boot.zfs.package
    pkgs.coreutils
    pkgs.curl
    pkgs.gawk
    pkgs.gnugrep
    pkgs.gnused
    pkgs.nettools
    pkgs.util-linux
  ]);
```

It basically just enables the generator and disables `zfs-mount.service`. Then it needs `diffutils` added to the `zed.settings.PATH`, but that option doesn't properly append different definitions so I had to `mkForce` it and copy the nixpkgs default for it.

I copied it from someone else, but unfortunately I can't remember who :P
