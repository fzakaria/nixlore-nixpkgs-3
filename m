From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: read dbus files only from the system profile
Date: Sun, 27 Dec 2026 08:04:11 +0000
Message-ID: <573943.rc5065205584@nixpkgs.nixlore.dev>
In-Reply-To: <573943.patch.48f22435751e@nixpkgs.nixlore.dev>
References: <573943@nixpkgs.nixlore.dev> <573943.patch.48f22435751e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573943#discussion_r5065205584
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227080411.21Z_u0oSu5KO9hBxND8z8leyY5DYh_C0yM5Vjs51plg@z>

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -85,16 +100,20 @@ in
> [...]
> +          {file}`«pkg»/etc/dbus-1/system.d` (legacy location)
>            {file}`«pkg»/share/dbus-1/system-services`
> -          {file}`«pkg»/etc/dbus-1/session.d`
>            {file}`«pkg»/share/dbus-1/session.d`
>            {file}`«pkg»/share/dbus-1/services`
> +
> +          The buses read these files from the system profile, so packages in
> +          {option}`environment.systemPackages` don't need to be listed here.

I'd rather we didn't document environment.systemPackages as a way to register dbus system services.

Any package there that ships a `system-services/*.service` can be run as root by any local user (or on boot!). This instead should be opt-in, like systemd.packages and services.udev.packages. I've raised https://github.com/NixOS/nixpkgs/issues/592854 to track that.

nixpkgs already reads system.path, so 👍  to fixing https://github.com/NixOS/nixpkgs/issues/303078 here. I will work on removing system.path separately (https://github.com/NixOS/nixpkgs/issues/592854).

I'd just drop this sentence so we don't encourage skipping services.dbus.packages for dbus system services.
