From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 262.2 -> 263
Date: Sun, 27 Dec 2026 12:28:17 +0000
Message-ID: <594575.rc5066252753@nixpkgs.nixlore.dev>
In-Reply-To: <594575.patch.9ba2cabf6774@nixpkgs.nixlore.dev>
References: <594575@nixpkgs.nixlore.dev> <594575.patch.9ba2cabf6774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594575#discussion_r5066252753
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227122817.bVTyGAQo4d5IrIJGpoyaNDM9XRlWiEIeZZ2_uDU8PKc@z>

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -207,6 +207,7 @@ let
>    ++ optionals cfg.package.withTimedated [
>      "dbus-org.freedesktop.timedate1.service"
>      "systemd-timedated.service"
> +    "systemd-timedated.socket"
>    ]
>    ++ optionals cfg.package.withLocaled [
>      "dbus-org.freedesktop.locale1.service"

Now that growfs, sleep and hibernate are optional wrt to systemdMinimal. You need to put systemd-growfs@.service, systemd-growfs-root.service, hibernate.target, suspend.target, sleep.target, systemd-hibernate.target, systemd-suspend*.service behind these options.
