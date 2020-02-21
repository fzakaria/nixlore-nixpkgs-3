From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualbox-image: add params
Date: Fri, 21 Feb 2020 16:40:27 +0000
Message-ID: <80736.rc382685460@nixpkgs.nixlore.dev>
In-Reply-To: <80736.rc382651551@nixpkgs.nixlore.dev>
References: <80736@nixpkgs.nixlore.dev> <80736.rc382651551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80736#discussion_r382685460
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
> @@ -45,10 +45,41 @@ in {
> [...]
>          '';
>        };
> +      params = mkOption {
> +        type = with types; attrsOf (oneOf [ str int bool (listOf str) ]);
> +        example = {
> +          audio = "alsa";
> +          rtcuseutc = "on";
> +          usb = "off";

Ah, good point. Let me find out how that is possible.
