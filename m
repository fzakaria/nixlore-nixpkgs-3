From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Remove cloud-init from the Openstack image configuration
Date: Fri, 08 Feb 2019 07:55:47 +0000
Message-ID: <54800.rc254980108@nixpkgs.nixlore.dev>
In-Reply-To: <54800.rc254979351@nixpkgs.nixlore.dev>
References: <54800@nixpkgs.nixlore.dev> <54800.rc254979351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54800#discussion_r254980108
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/openstack/openstack-image.nix b/nixos/maintainers/scripts/openstack/openstack-image.nix
> @@ -7,10 +7,10 @@ with lib;
> [...]
>    imports =
>      [ ../../../modules/installer/cd-dvd/channel.nix
> -      ../../../modules/virtualisation/nova-config.nix
> +      ../../../modules/virtualisation/openstack-config.nix
>      ];
>  
> -  system.build.novaImage = import ../../../lib/make-disk-image.nix {
> +  system.build.openstackImage = import ../../../lib/make-disk-image.nix {

I could do it.
I also plan to send a post on discourse to ask for some help to publish this image on the NixOS download page.
