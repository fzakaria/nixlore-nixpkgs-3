From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Fri, 05 Mar 2021 15:57:05 +0000
Message-ID: <63720.c791509577@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-791509577
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos-unstable kernel 5.4.79 (pkgs.linuxPackages_rpi4), neither sound nor wifi works.

My rpi4 is a 8GB version.

I have already set the firmware config "dtparam=audio=on" and enabled the `sound`.

my nixos information:
```
 - system: `"aarch64-linux"`
 - host os: `Linux 5.4.79, NixOS, 21.05pre273435.0aeba64fb26 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre273435.0aeba64fb26"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
```
$> lspci
00:00.0 PCI bridge: Broadcom Inc. and subsidiaries BCM2711 PCIe Bridge (rev 10)
01:00.0 USB controller: VIA Technologies, Inc. VL805 USB 3.0 Host Controller (rev 01)
$> aplay -l
aplay: device_list:274: no soundcards found...
```

```
$> sudo modprobe snd_bcm2835
$> ls /dev/snd/
seq  timer
$> cat /proc/asound/cards 
--- no soundcards ---
```


My configuration.nix is attached
[configuration.txt](https://github.com/NixOS/nixpkgs/files/6091625/configuration.txt)
