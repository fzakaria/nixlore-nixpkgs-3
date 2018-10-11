From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: check ruleset syntax during build
Date: Thu, 11 Oct 2018 11:28:28 +0000
Message-ID: <48201.rc224411493@nixpkgs.nixlore.dev>
In-Reply-To: <48201.rc224388148@nixpkgs.nixlore.dev>
References: <48201@nixpkgs.nixlore.dev> <48201.rc224388148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48201#discussion_r224411493
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -110,10 +110,15 @@ in
>        wantedBy = [ "multi-user.target" ];
>        reloadIfChanged = true;
>        serviceConfig = let
> +        # Check whether the file is syntactically valid
> +        checkedRulesetFile = pkgs.runCommand "nftables-rules-checked"
> +          { src = cfg.rulesetFile; }
> +          ''${pkgs.nftables}/bin/nft -c -f "$src" && cp $src $out'';

> Does this check attempt to resolve hostnames or network interfaces? This will not work inside sandboxes.

> Also loading port/service names from /etc/protocol or /etc/services would be a problem.

I'd say that this isn't really an issue, as long as we would provide an option to disable the checks. Many people probably don't use these features.
