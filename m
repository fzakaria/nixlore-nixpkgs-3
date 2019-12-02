From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/upower: Allow customization of UPower.conf
Date: Mon, 02 Dec 2019 18:42:31 +0000
Message-ID: <73968.rc352763201@nixpkgs.nixlore.dev>
In-Reply-To: <73968.rc352761018@nixpkgs.nixlore.dev>
References: <73968@nixpkgs.nixlore.dev> <73968.rc352761018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73968#discussion_r352763201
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

The alternative would be to create the file at this location, which would be more convenient if people wanted to inspect this result.

However, either way this should have a release note to notify people of the new module and to use it to manage upower's configuration.
