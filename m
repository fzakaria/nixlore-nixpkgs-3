From: "lykso" <lykso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALSA restore udev rule not working
Date: Mon, 06 Nov 2023 04:50:20 +0000
Message-ID: <54387.c1794082157@nixpkgs.nixlore.dev>
In-Reply-To: <54387@nixpkgs.nixlore.dev>
References: <54387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54387#issuecomment-1794082157
X-GitHub-Login: lykso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[I am also having this problem](https://codeberg.org/lykso/hardware-mnt-reform/issues/3). I found [a workaround](https://codeberg.org/lykso/hardware-mnt-reform/src/commit/19d1c317b36ccfa98296f6dad8ed6c0e2559e907/flake.nix#L137-L146), but [my machine is a little unusual](https://shop.mntre.com/products/mnt-reform) so YMMV. You'll likely want to leave out line 138, at any rate, as that's specific to my particular setup.

The workaround, minus line 138, for your convenience:

```
services.udev.extraRules = ''
ACTION=="add", SUBSYSTEM=="sound", KERNEL=="controlC*", KERNELS!="card*", TEST="${pkgs.alsa-utils}", TEST="/var/lib/alsa/asound.state, GOTO="alsa_restore_go", GOTO="alsa_restore_end"

LABEL="alsa_restore_go"
TEST!="/etc/alsa/state-daemon.conf",RUN+="${pkgs.alsa-utils}/bin/alsactl restore $attr{device/number}"
TEST=="/etc/alsa/state-daemon.conf",RUN+="${pkgs.alsa-utils}/bin/alsactl nrestore $attr{device/number}"

LABEL="alsa_restore_end"
'';
```
