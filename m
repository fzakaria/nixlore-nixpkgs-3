From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoipupdate: Init the module
Date: Tue, 24 Dec 2019 01:42:20 +0000
Message-ID: <73767.rc361041374@nixpkgs.nixlore.dev>
In-Reply-To: <73767.patch.1e4bd712662c@nixpkgs.nixlore.dev>
References: <73767@nixpkgs.nixlore.dev> <73767.patch.1e4bd712662c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73767#discussion_r361041374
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

Not sure whether to treat this as a password and use something like `licenseKeyFile` which would be a path to the file containing license key so as not to end up in nix store.
