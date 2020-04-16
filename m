From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] common-updater-scripts: add mark-broken script
Date: Thu, 16 Apr 2020 00:50:19 +0000
Message-ID: <85337.rc409216807@nixpkgs.nixlore.dev>
In-Reply-To: <85337.rc409215693@nixpkgs.nixlore.dev>
References: <85337@nixpkgs.nixlore.dev> <85337.rc409215693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85337#discussion_r409216807
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/mark-broken b/pkgs/common-updater/scripts/mark-broken
> @@ -0,0 +1,86 @@
> [...]
> +
> +if [ -z $newValue ]; then
> +  newValue="true"
> +fi
> +
> +nixFile=$(nix-instantiate --eval --json -E "with import ./. {}; (builtins.unsafeGetAttrPos \"description\" $attr.meta).file" | jq -r .)
> +if [[ ! -f "$nixFile" ]]; then
> +    die "Couldn't evaluate 'builtins.unsafeGetAttrPos \"meta\" $attr' to locate the .nix file!"

Yeah I thought about what meta attribute is set for almost all packages. If there is a better way to find the file containing the meta section for a nixpkgs attribute, it would be great to know it.
Otherwise we can try to improve the checks to detect if it found the wrong file, for example a specific check for make-derivation.nix.
