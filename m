From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: read dbus files only from the system profile
Date: Sun, 27 Dec 2026 08:22:42 +0000
Message-ID: <573943.rc5065273011@nixpkgs.nixlore.dev>
In-Reply-To: <573943.rc5065205584@nixpkgs.nixlore.dev>
References: <573943@nixpkgs.nixlore.dev> <573943.rc5065205584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573943#discussion_r5065273011
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Makes sense, I updated the description.
