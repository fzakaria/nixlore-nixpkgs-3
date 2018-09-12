From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: download using token, not password
Date: Wed, 12 Sep 2018 23:02:14 +0000
Message-ID: <46586.rc217215965@nixpkgs.nixlore.dev>
In-Reply-To: <46586.patch.ff22306255bf@nixpkgs.nixlore.dev>
References: <46586@nixpkgs.nixlore.dev> <46586.patch.ff22306255bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46586#discussion_r217215965
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/fetch.sh b/pkgs/games/factorio/fetch.sh
> @@ -14,42 +14,32 @@ curl="curl \
> [...]
> -
> -    exit 1
> -fi
> +Example:
> +{
> +  packageOverrides = pkgs: rec {
> +    factorio = pkgs.factorio.override {
> +      username = "<username or email address>";

nit: Insert a comment saying that this is confidential data and that it should not be shared.
follow-up: Use overlays instead of packageOverrides.
