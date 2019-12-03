From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/upower: Allow customization of UPower.conf
Date: Tue, 03 Dec 2019 02:31:17 +0000
Message-ID: <73968.rc352958768@nixpkgs.nixlore.dev>
In-Reply-To: <73968.rc352761018@nixpkgs.nixlore.dev>
References: <73968@nixpkgs.nixlore.dev> <73968.rc352761018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73968#discussion_r352958768
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
> @@ -54,6 +220,24 @@ in
>  
>      systemd.packages = [ cfg.package ];
>  
> +    systemd.services.upower.environment.UPOWER_CONF_FILE_NAME = pkgs.writeTextFile {

I have a stronger preference for having the file only at `/etc`.
It seems `UPOWER_CONF_FILE_NAME` was implemented for their integration testing.

Also, did you need to set the file name to that path manually?
It should be compiled it to read the configuration from this directory.
