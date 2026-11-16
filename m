From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pulumi-bin: 3.268.0 -> 3.283.0, add updateScript
Date: Mon, 16 Nov 2026 10:42:35 +0000
Message-ID: <560914.rc4584705688@nixpkgs.nixlore.dev>
In-Reply-To: <560914.rc4530924420@nixpkgs.nixlore.dev>
References: <560914@nixpkgs.nixlore.dev> <560914.rc4530924420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560914#discussion_r4584705688
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116104235.ZwXLr9zCemca8XdM2w3aZXah2O0rz6Nn5pL-0EQplW8@z>

> diff --git a/pkgs/by-name/pu/pulumi-bin/update.sh b/pkgs/by-name/pu/pulumi-bin/update.sh
> @@ -62,18 +63,29 @@ pulumi_repos=(
> [...]
> +# Latest version of a plugin according to the Pulumi registry
> +# (https://www.pulumi.com/registry/). Some names are also published by third
> +# parties, hence the filter on publisher and source.
> +function latestPluginVersion() {
> +  local plug="${1}"
> +  curl -fsSL "https://api.pulumi.com/api/preview/registry/packages?name=${plug}" \
> +    | jq -r '.packages[] | select(.publisher == "pulumi" and .source == "pulumi") | .version' \
> +    | head -n 1

Removed the `head` call. About ordering: I checked all 37 plugins, and the endpoint returns one entry per publisher/source, always the latest version. So there's nothing to sort. `sumologic` and `wavefront` also have a third-party opentofu entry, but the publisher/source filter already drops it. A `sort_by` on version strings would also put 6.9.0 after 6.10.0.

So the filter now also matches on `.name` and requires exactly one entry. If the API ever returns more or fewer, the script stops with "Could not determine the latest version" and doesn't write data.nix.
