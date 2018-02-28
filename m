From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Switch to Nix 2.0
Date: Wed, 28 Feb 2018 15:00:34 +0000
Message-ID: <34636.rc171272169@nixpkgs.nixlore.dev>
In-Reply-To: <34636.rc171042720@nixpkgs.nixlore.dev>
References: <34636@nixpkgs.nixlore.dev> <34636.rc171042720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34636#discussion_r171272169
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -57,150 +47,97 @@ while [ "$#" -gt 0 ]; do
> [...]
> +nix-env --store "$mountPoint" "${extraBuildFlags[@]}" \
> +        --extra-substituters "$sub" \
> +        -p $mountPoint/nix/var/nix/profiles/system --set "$system"
> +
> +# Copy the NixOS/Nixpkgs sources to the target as the initial contents
> +# of the NixOS channel.
> +if [[ -z $noChannelCopy ]]; then
> +    if [[ -z $channelPath ]]; then

Oh I guess I just haven't exposed that in the disk image machinery. I'll probably take a look after this is merged.
