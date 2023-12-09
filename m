From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] light: support brightness control keys
Date: Sat, 09 Dec 2023 12:37:59 +0000
Message-ID: <60804.rc1421413367@nixpkgs.nixlore.dev>
In-Reply-To: <60804.rc1274202070@nixpkgs.nixlore.dev>
References: <60804@nixpkgs.nixlore.dev> <60804.rc1274202070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60804#discussion_r1421413367
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/light.nix b/nixos/modules/programs/light.nix
> @@ -17,11 +18,59 @@ in
> [...]
>    config = mkIf cfg.enable {
>      environment.systemPackages = [ pkgs.light ];
>      services.udev.packages = [ pkgs.light ];
> +    services.actkbd = mkIf config.programs.light.brightnessKeys.enable {
> +      enable = true;
> +      bindings = let
> +        light = "${pkgs.light}/bin/light";
> +        step = toString config.programs.light.brightnessKeys.step;

Done, thanks!
