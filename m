From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Tue, 07 Aug 2018 18:02:08 +0000
Message-ID: <44556.rc208329141@nixpkgs.nixlore.dev>
In-Reply-To: <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208329141
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -0,0 +1,200 @@
> [...]
> +      in
> +        { inherit name; inherit path; })
> +    cfg.specs;
> +
> +  allSpecs = pkgs.buildEnv {
> +     name = "certmgr.d";
> +     paths = optional (specs != []) (pkgs.linkFarm "certmgr-specs" specs);
> +  };

This seems to be the same as just `allSpecs = pkgs.linkFarm "certmgr.d" specs;`
