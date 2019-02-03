From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway-beta: 1.0-beta.2 -> 1.0-rc1
Date: Sun, 03 Feb 2019 11:25:43 +0000
Message-ID: <55117.rc253297960@nixpkgs.nixlore.dev>
In-Reply-To: <55117.patch.ebe36008d610@nixpkgs.nixlore.dev>
References: <55117@nixpkgs.nixlore.dev> <55117.patch.ebe36008d610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55117#discussion_r253297960
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway-beta.nix b/nixos/modules/programs/sway-beta.nix
> @@ -60,10 +60,11 @@ in {
>      extraPackages = mkOption {
>        type = with types; listOf package;
>        default = with pkgs; [
> +        swaylock swayidle

This will probably still (temporarily) break a few setups as it obviously doesn't apply if `extraPackages` was overridden but IMO it's still the best option (e.g. compared to forcing these packages, introducing additional options, ...). We could print a warning if they're missing but that would be annoying for users who use other packages. And since it's a beta module I don't think this is a big problem.
