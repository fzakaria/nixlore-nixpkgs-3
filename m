From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Switch to Nix 2.0
Date: Tue, 27 Feb 2018 19:40:08 +0000
Message-ID: <34636.rc171042720@nixpkgs.nixlore.dev>
In-Reply-To: <34636.patch.84f93dd07ab9@nixpkgs.nixlore.dev>
References: <34636@nixpkgs.nixlore.dev> <34636.patch.84f93dd07ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34636#discussion_r171042720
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

Ooh, does this make the channel optional? I was just thinking of adding that feature to make-disk-image.nix, since it's quite annoying in many situations.
