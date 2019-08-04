From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [throttled] Enable custom config
Date: Sun, 04 Aug 2019 18:32:26 +0000
Message-ID: <65861.rc310398646@nixpkgs.nixlore.dev>
In-Reply-To: <65861.rc310386603@nixpkgs.nixlore.dev>
References: <65861@nixpkgs.nixlore.dev> <65861.rc310386603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65861#discussion_r310398646
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/throttled.nix b/nixos/modules/services/hardware/throttled.nix
> @@ -4,10 +4,21 @@ with lib;
> [...]
> +  customConfigFile =
> +    if cfg.customConfig != null
> +    then pkgs.writeText "lenovo_fix.conf" cfg.customConfig
> +    else null;
>  in {
>    options = {
>      services.throttled = {
>        enable = mkEnableOption "fix for Intel CPU throttling";

Good point! I've simplified the code!
