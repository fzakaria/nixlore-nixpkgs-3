From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add GNOME3 ISO, Don't run graphical installer ISOs as root
Date: Thu, 08 Aug 2019 10:35:07 +0000
Message-ID: <66313.rc311966962@nixpkgs.nixlore.dev>
In-Reply-To: <66313.patch.d181cc636da6@nixpkgs.nixlore.dev>
References: <66313@nixpkgs.nixlore.dev> <66313.patch.d181cc636da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66313#discussion_r311966962
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
> @@ -8,6 +8,30 @@ with lib;
>  {
>    imports = [ ./installation-cd-base.nix ];
>  
> +  users.extraUsers.live = {
> +    isNormalUser = true;
> +    uid = 1000;

We probably shouldn't use UIDs in the `>1000` range since that's reserved for users. Maybe just leave out the UID?
