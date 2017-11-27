From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: fix X.org session script logging
Date: Mon, 27 Nov 2017 00:58:37 +0000
Message-ID: <29401.rc153089789@nixpkgs.nixlore.dev>
In-Reply-To: <29401.patch.72fac55d0d99@nixpkgs.nixlore.dev>
References: <29401@nixpkgs.nixlore.dev> <29401.patch.72fac55d0d99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29401#discussion_r153089789
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -59,29 +59,30 @@ let
> [...]
> +        if [ -z "$_DID_SYSTEMD_CAT" ]; then
> +          export _DID_SYSTEMD_CAT=1
> +          exec ${config.systemd.package}/bin/systemd-cat -t xsession "$0" "$sessionType"
> +        fi
> +      ''}
> +
> +      ${optionalString cfg.displayManager.job.logToFile ''
> +        exec &> >(tee -a ~/.xsession-errors)

Looking at the old code for logging to file it seems to me like it actually didn't append. Perhaps it is best to not have `-a` here? Yes, I realize I added it, sorry!
