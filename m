From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pulumi-bin: 3.268.0 -> 3.283.0, add updateScript
Date: Tue, 10 Nov 2026 21:47:32 +0000
Message-ID: <560914.rc4530939914@nixpkgs.nixlore.dev>
In-Reply-To: <560914.patch.7e67baf14f77@nixpkgs.nixlore.dev>
References: <560914@nixpkgs.nixlore.dev> <560914.patch.7e67baf14f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560914#discussion_r4530939914
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110214732.ByZlC8ywwEsKJaMsxYFuT4Jhi5NgjV0FYtJlBLHqJSA@z>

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

Should probably be `printf "\n" >&2`
