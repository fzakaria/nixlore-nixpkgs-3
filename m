From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Sun, 08 Dec 2019 15:03:07 +0000
Message-ID: <75247.rc355192490@nixpkgs.nixlore.dev>
In-Reply-To: <75247.rc355191420@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev> <75247.rc355191420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#discussion_r355192490
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -35,6 +34,17 @@ in {
>        Please have a look at the "extraSessionCommands" example for running
>        programs natively under Wayland'';
>  
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.sway-unwrapped;
> +      defaultText = "pkgs.sway";

Fixed it, thank you.
