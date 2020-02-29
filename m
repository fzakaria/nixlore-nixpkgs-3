From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tlp: force necessary settings
Date: Sat, 29 Feb 2020 13:36:13 +0000
Message-ID: <81346.rc386028855@nixpkgs.nixlore.dev>
In-Reply-To: <81346.patch.9def8e15f815@nixpkgs.nixlore.dev>
References: <81346@nixpkgs.nixlore.dev> <81346.patch.9def8e15f815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81346#discussion_r386028855
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
> @@ -37,6 +37,21 @@ in
>  
>    ###### implementation
>    config = mkIf cfg.enable {
> +    warnings = with builtins.isNull;
> +    if !isNull config.powerManagement.scsiLinkPolicy then
> +      [ "You've set a non-null value for powerManagement.scsiLinkPolicy. The TLP module will override that decision." ]

This warning seems inaccurate to me.
Either the user didn't use mkForce, and the warning does not fire because the config is overriden by the module.
Or the user used something stronger than mkForce, and the "The TLP module will override that decision" part of the sentence is false.

The same applies below.
