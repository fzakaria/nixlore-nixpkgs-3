From: "brendan-hall" <brendan-hall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: download using token, not password
Date: Fri, 14 Sep 2018 11:21:48 +0000
Message-ID: <46586.rc217680776@nixpkgs.nixlore.dev>
In-Reply-To: <46586.patch.ff22306255bf@nixpkgs.nixlore.dev>
References: <46586@nixpkgs.nixlore.dev> <46586.patch.ff22306255bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46586#discussion_r217680776
X-GitHub-Login: brendan-hall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/fetch.sh b/pkgs/games/factorio/fetch.sh
> @@ -14,42 +14,32 @@ curl="curl \
> [...]
> +--data-urlencode username@username \
> +--data-urlencode token@token \
> +--location --fail $url > $out || {
> +  set +x
> +  echo <<EOF
> +Fetch failed.
> +Please ensure you have set the username and token with config.nix,'
> +or /etc/nix/nixpkgs-config.nix if on NixOS.'

Can we point out that your token can be found at https://www.factorio.com/profile
