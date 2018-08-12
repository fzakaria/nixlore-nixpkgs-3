From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm-enso-os-greeter: init at 0.2.1
Date: Sun, 12 Aug 2018 08:08:56 +0000
Message-ID: <44920.rc209446895@nixpkgs.nixlore.dev>
In-Reply-To: <44920.patch.2d1ecc482d12@nixpkgs.nixlore.dev>
References: <44920@nixpkgs.nixlore.dev> <44920.patch.2d1ecc482d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44920#discussion_r209446895
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/enso-os.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/enso-os.nix
> @@ -0,0 +1,167 @@
> [...]
> +      greeter = mkDefault {
> +        package = wrappedEnsoGreeter;
> +        name = "lightdm-enso-os-greeter";
> +      };
> +
> +      greeters = {
> +        gtk = {
> +          enable = false;

`enable = mkDefault false;` is better I guess.
