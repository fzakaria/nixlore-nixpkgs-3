From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos pykms: run via DynamicUser
Date: Mon, 15 Oct 2018 09:21:55 +0000
Message-ID: <48101.rc225094015@nixpkgs.nixlore.dev>
In-Reply-To: <48101.rc225084265@nixpkgs.nixlore.dev>
References: <48101@nixpkgs.nixlore.dev> <48101.rc225084265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48101#discussion_r225094015
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pykms.nix b/nixos/modules/services/misc/pykms.nix
> @@ -51,39 +40,38 @@ in {
> [...]
> -      };
> +    systemd.services.pykms = {
> +      description = "Python KMS";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      script = with pkgs; ''
> +        # python programs with DynamicUser = true require HOME to be set
> +        export HOME=${home}

Sure, but just not a very a good one... ;-)
