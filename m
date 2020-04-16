From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] common-updater-scripts: add mark-broken script
Date: Thu, 16 Apr 2020 08:08:45 +0000
Message-ID: <85337.rc409362693@nixpkgs.nixlore.dev>
In-Reply-To: <85337.rc409225625@nixpkgs.nixlore.dev>
References: <85337@nixpkgs.nixlore.dev> <85337.rc409225625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85337#discussion_r409362693
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/mark-broken b/pkgs/common-updater/scripts/mark-broken
> @@ -0,0 +1,86 @@
> [...]
> +    mv "$nixFile.bak" "$nixFile"
> +    die "Failed to mark the package as broken! Does it have a meta attribute?"
> +fi
> +
> +if [[ "$newValue" == "true" ]]; then
> +    # broken should evaluate to true in any case now
> +    markedSuccessfully=$(nix-instantiate --eval -E "with import ./. {}; $attr.meta.broken" || true)
> +    if [[ ! "$markedSuccessfully" == "true" ]]; then

Again the error being printed in case of failure is intended. And I don't really get the other part, can you try to phrase your suggestion differently?
