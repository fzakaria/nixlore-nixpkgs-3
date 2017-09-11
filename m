From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] synergy: Run as user, add crypto support
Date: Mon, 11 Sep 2017 18:03:18 +0000
Message-ID: <29220.rc138146278@nixpkgs.nixlore.dev>
In-Reply-To: <29220.rc138142717@nixpkgs.nixlore.dev>
References: <29220@nixpkgs.nixlore.dev> <29220.rc138142717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29220#discussion_r138146278
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/synergy.nix b/nixos/modules/services/misc/synergy.nix
> @@ -88,17 +106,29 @@ in
> [...]
> +          + optionalString (cfgC.enableCrypto)     "--enable-crypto"
> +          + cfgC.serverAddress;
>          serviceConfig.Restart = "on-failure";
>        };
>      })
>      (mkIf cfgS.enable {
> -      systemd.services."synergy-server" = {
> +      systemd.user.services."synergy-server" = {

That's how I use it, at least.  If we want to have synergy working on the display manager login screen, it would probably have to run as root.  My guess is that nearly all synergy users will find it acceptable to have synergy start after login, but I suppose I don't know that for certain.
