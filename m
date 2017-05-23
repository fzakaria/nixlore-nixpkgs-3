From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux_samus_4_11: init at 4.11.1
Date: Tue, 23 May 2017 22:31:19 +0000
Message-ID: <26038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26038
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch contains an expression for linux-samus kernel [1].

I've been using it for a few days and had no major problems so far.
Specific lines in `configuration.nix` the one might want to add are the following:

```shell
services.xserver.wacom.enable = true;
services.xserver.synaptics.enable = true;

boot.initrd.kernelModules = [ "i915" ];

boot.extraModprobeConfig = ''
  options snd_soc_sst_bdw_rt5677_mach index=0
  options snd-hda-intel index=1
'';
```

The sound can be controlled by the following instructions (without `-D pulse` as in original instruction):
```shell
amixer -q sset Master toggle
amixer -q sset Master 5%-
amixer -q sset Master 5%+
```

I have a problem with suspension: the led doesn't change it's colors and the touchscreen stops working after wake-up.
`mxt-app` doesn't seem to help here, so I turned it off:
```
services.logind.extraConfig = ''
  HandleLidSwitch = ignore
''
```

PS. I don't think we should build it in hydra, since there is not so many users and the build process takes about one hour on this laptop.
PPS. And again, many thanks to @abbradar for assistance in this pr!


[1] https://github.com/raphael/linux-samus

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26038
base-commit: 7bb98bb02cd25fb4764aa120bd990d669f74d17f
