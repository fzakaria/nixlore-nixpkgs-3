From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-manager: fix argument handling of sddm
Date: Mon, 17 Apr 2017 14:11:55 +0000
Message-ID: <23264.rc111746699@nixpkgs.nixlore.dev>
In-Reply-To: <23264.patch.3cca092a35e8@nixpkgs.nixlore.dev>
References: <23264@nixpkgs.nixlore.dev> <23264.patch.3cca092a35e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23264#discussion_r111746699
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -32,8 +32,14 @@ let
>      ''
>        #! ${pkgs.bash}/bin/bash
>  
> -      # Handle being called by SDDM.
> -      if test "''${1:0:1}" = / ; then eval exec $1 $2 ; fi
> +      # SSDM splits "Exec" line in .desktop file by whitespace and pass script path as $1

s/SSDM/SDDM/
