From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch --upgrade goes to tty1
Date: Tue, 01 May 2018 08:34:32 +0000
Message-ID: <39791.c385625317@nixpkgs.nixlore.dev>
In-Reply-To: <39791@nixpkgs.nixlore.dev>
References: <39791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39791#issuecomment-385625317
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, with a similar locale issue in my log:

```
$ nixos-rebuild switch
building Nix...
building the system configuration...
perl: warning: Setting locale failed.
perl: warning: Please check that your locale settings:
	LANGUAGE = (unset),
	LC_ALL = (unset),
	LC_CTYPE = "en_US.UTF-8",
	LANG = "en_US.UTF-8"
    are supported and installed on your system.
perl: warning: Falling back to the standard locale ("C").
stopping the following units: accounts-daemon.service, acpid.service, audit.service, cpufreq.service, kmod-static-nodes.service, network-local-commands.service, network-manager.service, network-setup.service, nix-daemon.service, nix-daemon.socket, nscd.service, rngd.service, rtkit-daemon.service, system.slice, systemd-modules-load.service, systemd-sysctl.service, systemd-timesyncd.service, systemd-tmpfiles-clean.timer, systemd-tmpfiles-setup-dev.service, systemd-udev-settle.service, systemd-udev-trigger.service, systemd-udevd-control.socket, systemd-udevd-kernel.socket, systemd-udevd.service, upower.service
```

Most of the time it reboots directly, but sometimes I land to a broken tty.

This is highly similar to bug #18158 no?

(Edit: more details. I'm not using `--upgrade` and I'm on `nixos-unstable` channel, updated yesterday)
