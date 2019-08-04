From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [throttled] Enable custom config
Date: Sun, 04 Aug 2019 13:11:28 +0000
Message-ID: <65861.rc310386603@nixpkgs.nixlore.dev>
In-Reply-To: <65861.patch.74efc8a22e0c@nixpkgs.nixlore.dev>
References: <65861@nixpkgs.nixlore.dev> <65861.patch.74efc8a22e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65861#discussion_r310386603
X-GitHub-Login: teto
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

customConfig is usually called extraConfig across nixpkgs. Also if you set a default of "", you can get rid of all your "null" checks. Ifyou want to only optionally write the file, just check it the string is not null
