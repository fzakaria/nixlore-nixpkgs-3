From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Wed, 24 Apr 2019 12:08:12 +0000
Message-ID: <59211.rc278090975@nixpkgs.nixlore.dev>
In-Reply-To: <59211.rc278038049@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev> <59211.rc278038049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r278090975
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
> @@ -0,0 +1,100 @@
> [...]
> +    ${pkgs.mautrix-whatsapp}/bin/mautrix-whatsapp -c $out/config.yaml -g -r $out/registration.yaml
> +  '';
> +
> +in
> +{
> +  options.services.mautrix-whatsapp = {
> +    enable = mkEnableOption {
> +      type = types.bool;

Thanks, I've some other module that I did which are not on this pattern ..
