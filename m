From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhcpcd service: clear exit code of exitHook
Date: Sat, 15 Apr 2017 12:39:22 +0000
Message-ID: <24909.rc111664441@nixpkgs.nixlore.dev>
In-Reply-To: <24909.patch.abfedd9dc321@nixpkgs.nixlore.dev>
References: <24909@nixpkgs.nixlore.dev> <24909.patch.abfedd9dc321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24909#discussion_r111664441
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -71,11 +71,7 @@ let
> [...]
>            # it"), so we silently lose time synchronisation. This also
>            # applies to openntpd.
> -          ${config.systemd.package}/bin/systemctl try-restart ntpd.service
> -          ${config.systemd.package}/bin/systemctl try-restart openntpd.service
> -
> -          # exit code of last command is propagated, so we have to clear it
> -          true
> +          ${config.systemd.package}/bin/systemctl try-reload-or-restart ntpd.service openntpd.service || true

We have now systemd-timesyncd in nixos as default. Does it require a reload too, or is it smart enough to resolving endpoints on its own?
