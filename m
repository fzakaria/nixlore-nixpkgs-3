From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add GNOME3 ISO, Don't run graphical installer ISOs as root
Date: Thu, 08 Aug 2019 10:24:31 +0000
Message-ID: <66313.rc311963113@nixpkgs.nixlore.dev>
In-Reply-To: <66313.patch.3ea02066872a@nixpkgs.nixlore.dev>
References: <66313@nixpkgs.nixlore.dev> <66313.patch.3ea02066872a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66313#discussion_r311963113
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -149,9 +149,15 @@ in rec {
>      inherit system;
>    });
>  
> -  iso_graphical = forMatchingSystems [ "x86_64-linux" ] (system: makeIso {
> -    module = ./modules/installer/cd-dvd/installation-cd-graphical-kde.nix;
> -    type = "graphical";
> +  iso_graphical_plasma5 = forMatchingSystems [ "x86_64-linux" ] (system: makeIso {

Note that renaming `iso_graphical` will break the NixOS channel generation script.
