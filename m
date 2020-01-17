From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Fri, 17 Jan 2020 11:02:29 +0000
Message-ID: <77734.rc367881532@nixpkgs.nixlore.dev>
In-Reply-To: <77734@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#discussion_r367881532
X-GitHub-Login: ianmjones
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

Is this a commonly used file name used for this?

If not, maybe this should be an option that uses this name as the default?

Better still, how about using an option that allows you to list config directories? Maybe `services.onedrive.configDirs` with the default value being `[ "~/.config/onedrive" ]`?
