From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pxe: init (WIP, do not merge)
Date: Mon, 18 May 2020 15:41:40 +0000
Message-ID: <83443.rc426719810@nixpkgs.nixlore.dev>
In-Reply-To: <83443.patch.f83561564454@nixpkgs.nixlore.dev>
References: <83443@nixpkgs.nixlore.dev> <83443.patch.f83561564454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83443#discussion_r426719810
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netboot.nix b/nixos/modules/services/networking/netboot.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +let
> +  configuration = with lib; {
> +    imports = [
> +        (pkgs.path + "/nixos/modules/installer/netboot/netboot-minimal.nix")
> +    ];
> +    ## Some useful options for setting up a new system
> +    services.mingetty.autologinUser = mkForce "root";

This might be a reasonable default, but some users might want to disable it. Is there a way to apply it without `mkForce`?
