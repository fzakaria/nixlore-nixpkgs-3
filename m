From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't disable NixOS service modem-manager
Date: Tue, 31 Jul 2018 08:17:22 +0000
Message-ID: <41055.c409136512@nixpkgs.nixlore.dev>
In-Reply-To: <41055@nixpkgs.nixlore.dev>
References: <41055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41055#issuecomment-409136512
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spinus yup, it was my first dumb guess too https://discourse.nixos.org/t/permanently-disable-systemd-services/263/2?u=danbst

But the core problem here is with package itself - it provides two services (`$out/etc/systemd/system/modem-manager.service` and `$out/etc/systemd/system/dbus-org.freedesktop.ModemManager1.service`), which systemd can handle as one service, but NixOS treats as separate services.

That explains why after `nixos-rebuild switch` both are stopped - because systemd handles service stop.

That also explains why both services should be disabled in NixOS configuration - otherwise one of them will be started on boot (systemd has lost information, that those services are linked to each other).
