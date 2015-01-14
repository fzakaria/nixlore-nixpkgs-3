From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] network-manager: update to 1.0.0
Date: Wed, 14 Jan 2015 20:02:47 +0000
Message-ID: <5754.c69981456@nixpkgs.nixlore.dev>
In-Reply-To: <5754@nixpkgs.nixlore.dev>
References: <5754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5754#issuecomment-69981456
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I have tested the libnm-gtk version. The NM applet shows nothing, and journalctl tells me:

```
an 14 21:01:08 nixos dbus[1664]: [system] Activating via systemd: service name='org.freedesktop.nm_dispatcher' unit='dbus-org.freedesktop.nm-dispatcher.service'
Jan 14 21:01:08 nixos systemd[1]: [/nix/store/f4b1zkcrxg7sd8x8dmbykpv2bpnzcq2w-network-manager-1.0.0/etc/systemd/system/dbus-org.freedesktop.nm-dispatcher.service:1] Assignment outside of section. Ignoring.
Jan 14 21:01:08 nixos systemd[1]: dbus-org.freedesktop.nm-dispatcher.service lacks both ExecStart= and ExecStop= setting. Refusing.
Jan 14 21:01:08 nixos dbus[1664]: [system] Activation via systemd failed for unit 'dbus-org.freedesktop.nm-dispatcher.service': Unit dbus-org.freedesktop.nm-dispatcher.service failed to load: Invalid argument. See system logs and 'systemctl status dbus-org.freedesktop.nm-dispatcher.service' for details.
```

So something must be missing.
