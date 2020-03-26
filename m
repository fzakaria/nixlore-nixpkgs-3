From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LightDM Tiny Greeter
Date: Thu, 26 Mar 2020 15:18:34 +0000
Message-ID: <80889.rc398655991@nixpkgs.nixlore.dev>
In-Reply-To: <80889.patch.99f860a7a3a4@nixpkgs.nixlore.dev>
References: <80889@nixpkgs.nixlore.dev> <80889.patch.99f860a7a3a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80889#discussion_r398655991
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/tiny.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/tiny.nix
> @@ -0,0 +1,92 @@
> [...]
> +        name = "lightdm-tiny-greeter";
> +      };
> +
> +    assertions = [
> +      {
> +        assertion = dmcfg.defaultSession != null;
> +        message = ''
> +          Please set: services.xserver.displayManager.defaultSession

Why, this assertion message doesn't give an explanation?
