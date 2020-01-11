From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefoxPackages.tor-browser: 8.5.6 -> 9.0.4
Date: Sat, 11 Jan 2020 12:51:33 +0000
Message-ID: <77507.rc365519726@nixpkgs.nixlore.dev>
In-Reply-To: <77507.patch.6d2e2b4eac11@nixpkgs.nixlore.dev>
References: <77507@nixpkgs.nixlore.dev> <77507.patch.6d2e2b4eac11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77507#discussion_r365519726
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -197,8 +197,127 @@ in {
> [...]
> +      (fetchpatch {
> +        url = "https://github.com/SLNOS/tor-browser/commit/87c24c7709e2c7657f8a304635e7fb18429229de.patch";
> +        sha256 = "1x5w3854w8ngms8kip8pwf621r1b4z4jm03s3j50nxi382gpdmn0";
> +      })
> +    ];
> +
> +    extraConfigureFlags = [
> +      "--disable-tor-launcher"

IMO this is the biggest issue I have with the way of packaging this. It is good to have a privacy focused variant of Firefox around but I doubt many people would expect this when they see `tor browser` because this has actually no connection to using tor. Arguably most people would expect a `tor browser` to use nothing but `tor`. This might not be your/our fault but just something I think we should be aware of.

Also: Shouldn't this be moved into the TB related default configure flags? Is this special about this version of TB?
