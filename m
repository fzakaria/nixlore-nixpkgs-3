From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scopes: init
Date: Wed, 25 Nov 2020 22:40:10 +0000
Message-ID: <61209.rc530678235@nixpkgs.nixlore.dev>
In-Reply-To: <61209.patch.2e7b28b52628@nixpkgs.nixlore.dev>
References: <61209@nixpkgs.nixlore.dev> <61209.patch.2e7b28b52628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61209#discussion_r530678235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/genie/setup-hook.sh b/pkgs/development/tools/misc/genie/setup-hook.sh
> @@ -0,0 +1,16 @@
> [...]
> +
> +    local flagsArray=(
> +        $genieFlags ${genieFlagsArray[@]}
> +        gmake
> +    )
> +
> +    echoCmd 'configure flags' "${flagsArray[@]}"
> +    genie "${flagsArray[@]}"

Please move this file into the nix file.
