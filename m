From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedesktop modules: init
Date: Wed, 15 Aug 2018 17:28:32 +0000
Message-ID: <45058.rc210344417@nixpkgs.nixlore.dev>
In-Reply-To: <45058.rc210262851@nixpkgs.nixlore.dev>
References: <45058@nixpkgs.nixlore.dev> <45058.rc210262851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45058#discussion_r210344417
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/menus.nix b/nixos/modules/config/xdg/menus.nix
> @@ -0,0 +1,24 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = mkIf config.xdg.menus.enable {
> +    environment.pathsToLink = [ 
> +      "/share/applications"
> +      "/share/applications-merged"

Ah yes, good spot.
