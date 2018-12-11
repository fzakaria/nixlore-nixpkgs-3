From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lightdm-gtk-greeter: make it overridable by other greeters
Date: Tue, 11 Dec 2018 06:15:31 +0000
Message-ID: <44926.rc240483854@nixpkgs.nixlore.dev>
In-Reply-To: <44926.rc236079936@nixpkgs.nixlore.dev>
References: <44926@nixpkgs.nixlore.dev> <44926.rc236079936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44926#discussion_r240483854
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix
> @@ -148,14 +148,19 @@ in
> [...]
> +      services.xserver.displayManager.lightdm.greeter = mkOptionDefault {
> +        package = wrappedGtkGreeter;
> +        name = "lightdm-gtk-greeter";
> +      };
>  
> -    environment.etc."lightdm/lightdm-gtk-greeter.conf".source = gtkGreeterConf;
> +    })
> +    (mkIf (ldmcfg.greeter.name == "lightdm-gtk-greeter") {

Fixed.
