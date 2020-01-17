From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Fri, 17 Jan 2020 10:51:56 +0000
Message-ID: <77734.rc367876739@nixpkgs.nixlore.dev>
In-Reply-To: <77734@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#discussion_r367876739
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/onedrive.nix b/nixos/modules/programs/onedrive.nix
> @@ -0,0 +1,73 @@
> [...]
> +		''
> +			# XDG_CONFIG_HOME is not recognized in the environment here.
> +			if [ -f $HOME/.config/onedrive-launcher ]
> +			then
> +				# Hopefully using underscore boundary helps locate variables
> +				for _onedrive_config_dirname_ in $(cat $HOME/.config/onedrive-launcher | grep -v '[ \t]*#' )
> +				do
> +					systemctl --user start onedrive@$_onedrive_config_dirname_

How does this handle the first run login requirements?

https://github.com/abraunegg/onedrive/blob/master/docs/USAGE.md#first-run-zap

Do you have to use `journalctl --user` to find the URL?
