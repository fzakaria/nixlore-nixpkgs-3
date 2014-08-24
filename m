From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd: Fixed to include/use modprobe config files
Date: Sun, 24 Aug 2014 15:10:51 +0000
Message-ID: <3505.c53196446@nixpkgs.nixlore.dev>
In-Reply-To: <3505@nixpkgs.nixlore.dev>
References: <3505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3505#issuecomment-53196446
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the contents of `modprobe.d/nixos.conf` on a VM test:

```
options firmware_class path=/nix/store/4bbfrrmccip9q77w2fbjsyz17l53951h-firmware
```

Which in turn references the full kernel store path:

``` sh
$ nix-store -qR /nix/store/4bbfrrmccip9q77w2fbjsyz17l53951h-firmware
/nix/store/nn6c00k5d5fn4bjhyfq8yi7v6ql8lg49-linux-3.12.26
/nix/store/s8jq50l13ra6dgna682kr4m219yk9fgv-microcode-intel-20140122
/nix/store/4bbfrrmccip9q77w2fbjsyz17l53951h-firmware
```
