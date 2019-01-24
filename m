From: "OlivierMarty" <OlivierMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duplicity: init
Date: Thu, 24 Jan 2019 05:21:26 +0000
Message-ID: <53463.rc250469383@nixpkgs.nixlore.dev>
In-Reply-To: <53463.rc245871623@nixpkgs.nixlore.dev>
References: <53463@nixpkgs.nixlore.dev> <53463.rc245871623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53463#discussion_r250469383
X-GitHub-Login: OlivierMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicity.nix b/nixos/modules/services/backup/duplicity.nix
> @@ -0,0 +1,99 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.duplicity = {
> +      description = "Backup files with duplicity.";
> +      script =
> +        ''
> +          ${optionalString (cfg.secretFile != null) ''source "${toString cfg.secretFile}"''}

Thanks!
