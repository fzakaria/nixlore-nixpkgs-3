From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jujutsu: init
Date: Thu, 02 Jul 2026 16:27:50 +0000
Message-ID: <537239.rc3514625259@nixpkgs.nixlore.dev>
In-Reply-To: <537239.patch.299d9bd21bdd@nixpkgs.nixlore.dev>
References: <537239@nixpkgs.nixlore.dev> <537239.patch.299d9bd21bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537239#discussion_r3514625259
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260702162750.1mthr8wWgxG9itZQFhjDTh5G_gx8iDVdQA2PrTdr2-I@z>

> diff --git a/nixos/modules/programs/jujutsu.nix b/nixos/modules/programs/jujutsu.nix
> @@ -0,0 +1,70 @@
> [...]
> +    mkIf
> +    mkOption
> +    mkPackageOption
> +    versionAtLeast
> +    ;
> +in
> +{
> +  meta.maintainers = cfg.package.meta.maintainers;

Huh, this would make the maintainer list dependent of how the module is configured. This should probably either be `pkgs.jujutsu.meta.maintainers`, `options.programs.jujutsu.package.default.meta.maintainers`, or just an explicit copy of the maintainer list from `pkgs/by-name/ju/jujutsu/package.nix`, if everybody agrees to be maintainer of the module as well...
