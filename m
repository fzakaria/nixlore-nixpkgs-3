From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add services.nextcloud.autoUpdateApps
Date: Tue, 21 May 2019 09:59:22 +0000
Message-ID: <61717.rc285946580@nixpkgs.nixlore.dev>
In-Reply-To: <61717.rc285944547@nixpkgs.nixlore.dev>
References: <61717@nixpkgs.nixlore.dev> <61717.rc285944547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61717#discussion_r285946580
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -257,6 +257,23 @@ in {
> [...]
> +        '';
> +      };
> +      startAt = mkOption {
> +        type = with types; either str (listOf str);
> +        default = "05:00:00";
> +        example = "Sun 14:00:00";
> +        description = ''
> +          When to run the update. See `systemd.services.<name>.startAt`.

For completeness, I opened https://github.com/NixOS/nixpkgs/issues/61800, but I guess for now, escaping on your side for now should be fine :-)
