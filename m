From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installer: Don't run as root
Date: Thu, 08 Aug 2019 19:26:38 +0000
Message-ID: <66338.rc312205405@nixpkgs.nixlore.dev>
In-Reply-To: <66338.patch.397c7d26fcb0@nixpkgs.nixlore.dev>
References: <66338@nixpkgs.nixlore.dev> <66338.patch.397c7d26fcb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66338#discussion_r312205405
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
> @@ -8,6 +8,16 @@ with lib;
>  {
>    imports = [ ./installation-cd-base.nix ];
>  
> +  # Whitelist wheel users to do anything
> +  # This is useful for things like pkexec

Maybe should add a caution here that this is explicitly dangerous, and should only be used for livecds. ... Just in case it gets copy-pasted somewhere.
