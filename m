From: "SRGOM" <SRGOM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Fri, 17 Jan 2020 12:48:09 +0000
Message-ID: <77734.rc367919000@nixpkgs.nixlore.dev>
In-Reply-To: <77734.rc367881532@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev> <77734.rc367881532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#discussion_r367919000
X-GitHub-Login: SRGOM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/onedrive.nix b/nixos/modules/programs/onedrive.nix
> @@ -0,0 +1,73 @@
> [...]
> +let
> +  cfg = config.programs.onedrive;
> +
> +	onedriveLauncher =  pkgs.writeShellScriptBin
> +		"onedrive-launcher"
> +		''
> +			# XDG_CONFIG_HOME is not recognized in the environment here.
> +			if [ -f $HOME/.config/onedrive-launcher ]

I am not too keen on doing things at the "system" level, this is thing that should be done at user level. 

Basically the user does what he always does- initialize with oauth and config, and then the service runs as is. Except this time, you can have multiple accounts.

The filename- "onedrive-launcher" is not standard. This is our creation. Once again, it's per user and hence probably good to keep standard and also not customizable per system (if it were customizable per user that would have been fine)
