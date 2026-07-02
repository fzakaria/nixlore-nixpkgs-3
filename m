From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jujutsu: init
Date: Thu, 02 Jul 2026 16:26:06 +0000
Message-ID: <537239.rc3514614756@nixpkgs.nixlore.dev>
In-Reply-To: <537239.patch.299d9bd21bdd@nixpkgs.nixlore.dev>
References: <537239@nixpkgs.nixlore.dev> <537239.patch.299d9bd21bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537239#discussion_r3514614756
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260702162606.34w1xcuC1hRmJJacZ7BNTtyg_7Ih_vBclQKDuN75mgo@z>

> diff --git a/nixos/modules/programs/jujutsu.nix b/nixos/modules/programs/jujutsu.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +    package = mkPackageOption pkgs "jujutsu" { };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    environment.etc."jj/config.toml" = mkIf (cfg.settings != { }) {

IMHO I think it's a bit confusing to the user when using default settings results in no `config.toml` compared to an empty one... the user set `enable=true;` after all.
