From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pulumi-bin: 3.268.0 -> 3.283.0, add updateScript
Date: Tue, 10 Nov 2026 21:45:58 +0000
Message-ID: <560914.rc4530924420@nixpkgs.nixlore.dev>
In-Reply-To: <560914.patch.7e67baf14f77@nixpkgs.nixlore.dev>
References: <560914@nixpkgs.nixlore.dev> <560914.patch.7e67baf14f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560914#discussion_r4530924420
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261110214558.oSJV5Dfy0Ydx9DM6et-hOU5qJUcl8HyxSyEzoYPQPoY@z>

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

(Not blocking) I'd prefer to avoid the `head` call; it should be possible to get the top result just using `jq`.

(Probably blocking) I'm wary this assumes the output from the `curl` call will be in order. That might be true now, but it seems like it'd be safer to put a `sort_by` in the `jq` pipeline too.
