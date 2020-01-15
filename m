From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoipupdate: Init the module
Date: Wed, 15 Jan 2020 13:57:51 +0000
Message-ID: <73767.rc366888032@nixpkgs.nixlore.dev>
In-Reply-To: <73767.rc361041374@nixpkgs.nixlore.dev>
References: <73767@nixpkgs.nixlore.dev> <73767.rc361041374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73767#discussion_r366888032
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/geoipupdate.nix b/nixos/modules/services/misc/geoipupdate.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +    accountID = mkOption {
> +      description = "Account ID of your Maxmind account (or 0 for free GeoLite DBs)";
> +      type = str;
> +      default = "0";
> +    };
> +
> +    licenseKey = mkOption {

Other possibility would be to add an option which accepts path to the complete configuration file, which the user can place outside of /nix/store if desired.
