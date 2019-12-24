From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoipupdate: Init the module
Date: Tue, 24 Dec 2019 01:54:40 +0000
Message-ID: <73767.rc361042781@nixpkgs.nixlore.dev>
In-Reply-To: <73767.patch.1e4bd712662c@nixpkgs.nixlore.dev>
References: <73767@nixpkgs.nixlore.dev> <73767.patch.1e4bd712662c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73767#discussion_r361042781
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/geoipupdate.nix b/nixos/modules/services/misc/geoipupdate.nix
> @@ -0,0 +1,84 @@
> [...]
> +    ${concatStringsSep "\n" (mapAttrsToList (k: v: "${k} ${v}") cfg.extraConfig)}
> +  '';
> +in {
> +  options.services.geoipupdate = with types; {
> +    enable = mkEnableOption "the automated GeoIP updater";
> +
> +    accountID = mkOption {
> +      description = "Account ID of your Maxmind account (or 0 for free GeoLite DBs)";

Nitpick: they seem to capitalize the name as MaxMind.
