From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: set favorite-apps
Date: Wed, 14 Aug 2019 20:06:59 +0000
Message-ID: <66638.rc314059425@nixpkgs.nixlore.dev>
In-Reply-To: <66638.patch.83c0b5f06ffb@nixpkgs.nixlore.dev>
References: <66638@nixpkgs.nixlore.dev> <66638.patch.83c0b5f06ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66638#discussion_r314059425
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
> @@ -67,7 +70,9 @@ in {
>        };
>  
>        extraGSettingsOverridePackages = mkOption {
> -        default = [];
> +        default = [] ++ [
> +          pkgs.gnome3.gnome-shell

Won’t the default value get overridden by user’s setting? For example, I have `extraGSettingsOverridePackages = with pkgs; [ gnome3.nautilus gnome3.gnome-settings-daemon gtk3 ];`.
