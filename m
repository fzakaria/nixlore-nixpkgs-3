From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Mon, 31 May 2021 22:32:22 +0000
Message-ID: <82455.c851704770@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-851704770
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used `sudo rsync -av --delete` to copy over the sdimage's partition 1 (firmware) files from a recent image (`nixos-sd-image-20.09.4211.ad3dcab698f-aarch64-linux.img.zst`) to partition 1 of my sd card -- no luck. Next I tried copying over the whole partition 1 with `dd` (both were 30M), still no luck.

I am still using `kernelPackages = pkgs.linuxPackages_rpi3;`.

On the uboot screen, if I go a few versions back I can get it to boot:

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.6.14, NixOS, 20.03.1950.48723f48ab9 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.3328.6d1a044fc9f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

After `sudo nixos-rebuild switch` and a reboot, I am still stuck at `Starting kernel...`. No SSH comes up, never joins network (ethernet), unplugging and replugging HDMI and keyboard have no effect.
