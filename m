From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pulumi-bin: 3.268.0 -> 3.283.0, add updateScript
Date: Mon, 16 Nov 2026 10:42:32 +0000
Message-ID: <560914.rc4584705176@nixpkgs.nixlore.dev>
In-Reply-To: <560914.rc4530939914@nixpkgs.nixlore.dev>
References: <560914@nixpkgs.nixlore.dev> <560914.rc4530939914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560914#discussion_r4584705176
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116104232.YGOyZN_GHOM205ljfq-Pev2dRGGzN21coHN94ts1KNs@z>

> diff --git a/pkgs/by-name/pu/pulumi-bin/update.sh b/pkgs/by-name/pu/pulumi-bin/update.sh
> @@ -62,18 +63,29 @@ pulumi_repos=(
> [...]
> +# Dynamically builds the plugin array.
>  plugin_num=1
>  plugins=()
>  for key in "${pulumi_repos[@]}"; do
> -  plugin="${key}=$(gh api "repos/pulumi/pulumi-${key}/releases/latest" --jq '.tag_name | sub("^v"; "")')"
> +  version=$(latestPluginVersion "${key}")
> +  if [ -z "${version}" ]; then
> +    printf "\n"

Fixed
