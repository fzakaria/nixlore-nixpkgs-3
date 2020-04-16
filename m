From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] common-updater-scripts: add mark-broken script
Date: Thu, 16 Apr 2020 15:35:01 +0000
Message-ID: <85337.rc409653109@nixpkgs.nixlore.dev>
In-Reply-To: <85337.rc409220842@nixpkgs.nixlore.dev>
References: <85337@nixpkgs.nixlore.dev> <85337.rc409220842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85337#discussion_r409653109
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/mark-broken b/pkgs/common-updater/scripts/mark-broken
> @@ -0,0 +1,86 @@
> [...]
> +    markedSuccessfully=$(nix-instantiate --eval -E "with import ./. {}; $attr.meta.broken" || true)
> +    if [[ ! "$markedSuccessfully" == "true" ]]; then
> +        mv "$nixFile.bak" "$nixFile"
> +        die "Couldn't verify the broken attribute to be set correctly, restoring backup!"
> +    fi
> +else
> +    # we can not check if broken evaluates to the correct value, but we can check that it does evaluate
> +    if ! nix-instantiate --eval -E "with import ./. {}; $attr.meta.broken" >/dev/null; then

That's fair.
