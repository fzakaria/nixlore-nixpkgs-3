From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules: add greenclip user service
Date: Tue, 23 Jul 2019 00:51:25 +0000
Message-ID: <54913.rc306089953@nixpkgs.nixlore.dev>
In-Reply-To: <54913.rc305659130@nixpkgs.nixlore.dev>
References: <54913@nixpkgs.nixlore.dev> <54913.rc305659130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54913#discussion_r306089953
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/greenclip.nix b/nixos/modules/services/misc/greenclip.nix
> @@ -0,0 +1,31 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.greenclip;
> +in {
> +
> +  options.services.greenclip = {
> +    enable = mkEnableOption "Whether to enable the greenclip daemon that will listen to selections";

@teto True, just saw the mkEnableOption source. Fixed.
