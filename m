From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bees: init at 0.6.1; nixos/modules: services.bees init
Date: Wed, 28 Nov 2018 16:47:01 +0000
Message-ID: <48423.rc237168963@nixpkgs.nixlore.dev>
In-Reply-To: <48423.rc235273923@nixpkgs.nixlore.dev>
References: <48423@nixpkgs.nixlore.dev> <48423.rc235273923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48423#discussion_r237168963
X-GitHub-Login: 7c6f434c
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

Oh. It is in the second application of the `-d ''` idiom and I was looking at the ~second~ first one
