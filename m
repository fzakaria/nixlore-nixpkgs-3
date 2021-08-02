From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS image with latest kernel & ZFS Support
Date: Mon, 02 Aug 2021 08:39:00 +0000
Message-ID: <58959.c890841662@nixpkgs.nixlore.dev>
In-Reply-To: <58959@nixpkgs.nixlore.dev>
References: <58959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58959#issuecomment-890841662
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've hit this on latest 21.05:

```
error: Package ‘zfs-kernel-2.0.5-5.13.6’ in /home/ielectric/dev/nixpkgs/pkgs/os-specific/linux/zfs/default.nix:175 is marked as broken, refusing to evaluate.
```

Workaround is to build a custom image with:

```
boot.supportedFilesystems = lib.mkForce [ "btrfs" "reiserfs" "vfat" "f2fs" "xfs" "ntfs" "cifs" ];
```
