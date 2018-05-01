From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch --upgrade goes to tty1
Date: Tue, 01 May 2018 04:06:08 +0000
Message-ID: <39791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39791
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I run ``nixos-rebuild switch --upgrade``, NixOS goes to tty1, and I can't login there: nothing I type shows up in the screen.

I get the following output:
```
unpacking channels...
building Nix...
building the system configuration...
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
	LANGUAGE = (unset),
	LC_ALL = (unset),
	LC_MEASUREMENT = "nl_NL.UTF-8",
	LC_PAPER = "nl_NL.UTF-8",
	LC_MONETARY = "nl_NL.UTF-8",
	LC_NAME = "nl_NL.UTF-8",
	LC_ADDRESS = "nl_NL.UTF-8",
	LC_TELEPHONE = "nl_NL.UTF-8",
	LC_IDENTIFICATION = "nl_NL.UTF-8",
	LC_TIME = "nl_NL.UTF-8",
	LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").
stopping the following units: alsa-store.service, audit.service, chronyd.service, cups.service, fstrim.timer, kmod-static-nodes.service, network-local-commands.service, network-manager.service, network-setup.service, nix-daemon.service, nix-daemon.socket, nscd.service, psd-resync.timer, psd.service, smartd.service, system.slice, systemd-modules-load.service, systemd-sysctl.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-settle.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service, thinkfan.service, tlp.service, udisks2.service, wpa_supplicant.service
/nix/store/p1zqgifnq0zzzv19fpprm3157jq19czi-nixos-rebuild/bin/nixos-rebuild: line 235:  2974 Hangup                  "$@"
```

It might be related to [these lines](https://github.com/magnetophon/nixosConfig/blob/master/common.nix#L465-L478) in my config.


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.5, NixOS, 18.09pre138687.1b1be29bf82 (Jellyfish)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(bart): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39791
