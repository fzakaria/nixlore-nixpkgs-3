From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/duplicity: init
Date: Tue, 08 Jan 2019 03:47:57 +0000
Message-ID: <53463.rc245870498@nixpkgs.nixlore.dev>
In-Reply-To: <53463.patch.7a878660a7f0@nixpkgs.nixlore.dev>
References: <53463@nixpkgs.nixlore.dev> <53463.patch.7a878660a7f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53463#discussion_r245870498
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/duplicity.nix b/nixos/modules/services/backup/duplicity.nix
> @@ -0,0 +1,99 @@
> [...]
> +        ''
> +          ${optionalString (cfg.secretFile != null) ''source "${toString cfg.secretFile}"''}
> +          exec ${pkgs.duplicity}/bin/duplicity \
> +            "${toString cfg.root}" \
> +            "${toString cfg.targetUrl}" \
> +            ${concatMapStringsSep " " (p: ''--include "${toString p}"'') cfg.include} \
> +            ${concatMapStringsSep " " (p: ''--exclude "${toString p}"'') cfg.exclude} \
> +            ${concatStringsSep " " cfg.extraOptions}

Use `lib.escapeShellArgs` instead, maybe even for all arguments (by constructing a list with all of them, then using that function).
