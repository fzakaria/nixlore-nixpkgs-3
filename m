From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildImage: support impure dates
Date: Thu, 20 Sep 2018 16:05:14 +0000
Message-ID: <47005.rc219224699@nixpkgs.nixlore.dev>
In-Reply-To: <47005.patch.19e82bb5e18d@nixpkgs.nixlore.dev>
References: <47005@nixpkgs.nixlore.dev> <47005.patch.19e82bb5e18d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47005#discussion_r219224699
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -450,11 +450,18 @@ rec {
> [...]
> +            os = "linux";
> +          });
> +          impure = runCommand "${baseName}-config.json"
> +            { buildInputs = [ jq ]; }
> +            ''
> +               jq ".created = \"$(TZ=utc date --iso-8601="seconds")\"" ${pure} > $out
> +            '';
> +        in if created == "now" then impure else pure;

there was some question about why not just use `builtins.currentTime`.

`builtins.currentTime` will _never_ be a cache hit, whereas this method will cache while still achieving the intended effect.
