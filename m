From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redshift: rework to use config file
Date: Tue, 27 Nov 2018 19:29:53 +0000
Message-ID: <50979.rc236813105@nixpkgs.nixlore.dev>
In-Reply-To: <50979.rc236079011@nixpkgs.nixlore.dev>
References: <50979@nixpkgs.nixlore.dev> <50979.rc236079011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50979#discussion_r236813105
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -93,52 +34,59 @@ in {
> [...]
> +        times = [ cfg.config.redshift.dawn-time cfg.config.redshift.dusk-time ];
> +        mechanisms = [ (allThe coordinates) (allThe times) ];
> +        manualLocationProvider = cfg.config.redshift.location-provider == "manual";
> +      in
> +        (map together [
> +          {
> +            names = "Latitude and longitude";
> +            items = coordinates;

The tradeoff in integrating this is that the error message becomes both longer and less accurate.
Given that we need something like this anyway for `dusk-time` and `dawn-time`, would you still like it removed?
