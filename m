From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Mon, 06 Aug 2018 19:56:06 +0000
Message-ID: <44556.rc208010461@nixpkgs.nixlore.dev>
In-Reply-To: <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208010461
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/certmgr.nix b/nixos/tests/certmgr.nix
> @@ -0,0 +1,163 @@
> [...]
> +      description = "Initialize the cfssl CA";
> +      wantedBy    = [ "multi-user.target" ];
> +      serviceConfig = {
> +        User             = "cfssl";
> +        Type             = "oneshot";
> +        WorkingDirectory = config.services.cfssl.dataDir;
> +      };
> +      script = with pkgs; ''

I think it would be nicer without `with pkgs;` here, it's only needed 3 times and it's rather short.
