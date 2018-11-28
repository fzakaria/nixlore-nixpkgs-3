From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Wed, 28 Nov 2018 16:37:52 +0000
Message-ID: <48423.rc237164795@nixpkgs.nixlore.dev>
In-Reply-To: <48423.rc235273923@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.rc235273923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r237164795
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bees/bees-service-wrapper b/pkgs/tools/filesystems/bees/bees-service-wrapper
> @@ -0,0 +1,197 @@
> [...]
> +    if ! readConfigFileIfExists "$bees_config_dir/UUID=$fs_spec.conf"; then
> +      # Legacy approach to finding a config file: Grep for a *.conf file
> +      # containing the UUID within its text. Permitting spaces around the "="
> +      # appears to be a bug, but is retained for compatibility with the
> +      # original upstream script.
> +      allConfFiles=( "$bees_config_dir"/*.conf )
> +      if (( ${#allConfFiles[@]} )); then
> +        readarray -d '' -t matchingConfFiles < <(grep -E -l -Z "^[^#]*UUID[[:space:]]*=[[:space:]]*" "$bees_config_dir"/*.conf)

The comment is in the current codebase; see https://github.com/NixOS/nixpkgs/blob/7fa9a9c0010f6ea80cdf79b047ccf461ad4ade94/pkgs/tools/filesystems/bees/bees-service-wrapper#L112
