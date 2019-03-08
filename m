From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Fri, 08 Mar 2019 19:43:46 +0000
Message-ID: <57027.rc263905737@nixpkgs.nixlore.dev>
In-Reply-To: <57027.rc263894332@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev> <57027.rc263894332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#discussion_r263905737
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome3/gnome-settings-daemon.nix b/nixos/modules/services/desktops/gnome3/gnome-settings-daemon.nix
> @@ -40,6 +40,18 @@ in
> [...]
>  
> +    security.wrappers.gsd-backlight-helper.source = "${pkgs.gnome3.gnome-settings-daemon}/libexec/gsd-backlight-helper";
> +
> +    nixpkgs.overlays = [
> +      (self: super: {
> +        gnome3 = super.gnome3.overrideScope' (gself: gsuper: {
> +          gnome-settings-daemon = gsuper.gnome-settings-daemon.override {
> +            inherit (config.security) wrapperDir;

> Do we really gain much by passing config.security.wrapperDir through an overlay btw? It's not supposed to be modified, so the only reason to do the override is not having to change the default in gnome-settings-daemon if the wrapperDir changes (which I'm guessing should happen very rarely)

No disagreement on that point, description of `wrapperDir` says:
> It should not be overriden.

Though one concern from the original pr that maybe needs some care
> I have this vague feeling that the entire preFixup hook should only happen when the NixOS module is what's using the gsd package, since otherwise there's no /run/wrappers copy of the helper.
