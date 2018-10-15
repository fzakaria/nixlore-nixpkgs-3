From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos pykms: run via DynamicUser
Date: Mon, 15 Oct 2018 08:50:13 +0000
Message-ID: <48101.rc225084265@nixpkgs.nixlore.dev>
In-Reply-To: <48101.patch.1c30532b6d95@nixpkgs.nixlore.dev>
References: <48101@nixpkgs.nixlore.dev> <48101.patch.1c30532b6d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48101#discussion_r225084265
X-GitHub-Login: lheckemann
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

Any reason to set this in the script rather than with systemd.services.pykms.environment?
