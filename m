From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] synergy: Run as user, add crypto support
Date: Mon, 11 Sep 2017 17:49:32 +0000
Message-ID: <29220.rc138142717@nixpkgs.nixlore.dev>
In-Reply-To: <29220.patch.2d37991a3ea9@nixpkgs.nixlore.dev>
References: <29220@nixpkgs.nixlore.dev> <29220.patch.2d37991a3ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29220#discussion_r138142717
X-GitHub-Login: Mic92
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

This requires the user to be logged in (so that a `systemd --user` instance is spawned). Is this desired for this kind of service?
