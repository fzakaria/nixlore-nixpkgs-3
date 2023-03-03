From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: light is not working withough root
Date: Fri, 03 Mar 2023 20:10:47 +0000
Message-ID: <48623.c1454072426@nixpkgs.nixlore.dev>
In-Reply-To: <48623@nixpkgs.nixlore.dev>
References: <48623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48623#issuecomment-1454072426
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okso
- `light` doesn't report permission errors by default. Use [`light -v 3`](https://github.com/haikarainen/light#extra-options) to see errors.
- adding `light` [package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/light/default.nix) to user env doesn't install the needed udev rule, so requires `sudo light ...`. This is as expected.
- To install the udev rule file, NixOS `programs.light.enable` is needed.
- To get the permissions from the rule file applied without restarting, run `sudo systemctl restart systemd-udev-trigger.service`. (`udevadm control --reload-rules && udevadm trigger` isn't sufficient, not sure why but see `systemctl cat systemd-udev-trigger.service`). This seems like a bug. Shouldn't installing new rule files trigger this unit to restart? I searched through past issues but didn't find a clear answer.
