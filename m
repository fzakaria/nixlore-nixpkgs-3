From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lightdm-gtk-greeter: make it overridable by other greeters
Date: Sun, 25 Nov 2018 16:26:08 +0000
Message-ID: <44926.rc236079936@nixpkgs.nixlore.dev>
In-Reply-To: <44926.patch.7fe402131eb2@nixpkgs.nixlore.dev>
References: <44926@nixpkgs.nixlore.dev> <44926.patch.7fe402131eb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44926#discussion_r236079936
X-GitHub-Login: infinisil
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

Shouldn't this also be conditioned on `ldmcfg.enable` and `cfg.enable`?
