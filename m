From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/upower: Allow customization of UPower.conf
Date: Mon, 02 Dec 2019 18:37:31 +0000
Message-ID: <73968.rc352761018@nixpkgs.nixlore.dev>
In-Reply-To: <73968.patch.f83a83f964a9@nixpkgs.nixlore.dev>
References: <73968@nixpkgs.nixlore.dev> <73968.patch.f83a83f964a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73968#discussion_r352761018
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
> @@ -54,6 +220,24 @@ in
>  
>      systemd.packages = [ cfg.package ];
>  
> +    systemd.services.upower.environment.UPOWER_CONF_FILE_NAME = pkgs.writeTextFile {

We have to be careful about this because /etc/UPower/UPower.conf could be used in some config settings (via ```environment.etc."UPower/UPower.conf"```.)
