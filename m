From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] icinga2: init at 2.7.0
Date: Tue, 26 Sep 2017 04:06:43 +0000
Message-ID: <29577.rc140953226@nixpkgs.nixlore.dev>
In-Reply-To: <29577.patch.0ca9fbfea08c@nixpkgs.nixlore.dev>
References: <29577@nixpkgs.nixlore.dev> <29577.patch.0ca9fbfea08c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29577#discussion_r140953226
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/icinga2.nix b/nixos/modules/services/monitoring/icinga2.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +let
> +  cfg = config.services.icinga2;
> +  environment = pkgs.writeText "icinga-env" ''
> +    DAEMON=${pkgs.icinga2}/sbin/icinga2
> +    ICINGA2_CONFIG_FILE=/etc/icinga2/icinga2.conf
> +    ICINGA2_RUN_DIR=/var/run
> +    ICINGA2_STATE_DIR=/var/icinga2

Should be /var/lib/icinga2 to be in line with other packages.
