From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: make configurable, can whitelist applications
Date: Mon, 20 Aug 2018 16:22:59 +0000
Message-ID: <45306.rc211324240@nixpkgs.nixlore.dev>
In-Reply-To: <45306.rc211319304@nixpkgs.nixlore.dev>
References: <45306@nixpkgs.nixlore.dev> <45306.rc211319304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45306#discussion_r211324240
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -7,6 +7,56 @@ with lib;
>  let
>    # the demo agent isn't built by default, but we need it here
>    package = pkgs.geoclue2.override { withDemoAgent = config.services.geoclue2.enableDemoAgent; };
> +
> +  cfg = config.services.geoclue2;
> +
> +  tf = value: if value then "true" else "false";

Don't know how I missed that because I felt like that should be a thing.
