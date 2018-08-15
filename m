From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedesktop modules: init
Date: Wed, 15 Aug 2018 13:12:29 +0000
Message-ID: <45058.rc210262851@nixpkgs.nixlore.dev>
In-Reply-To: <45058.patch.13e2e19158bc@nixpkgs.nixlore.dev>
References: <45058@nixpkgs.nixlore.dev> <45058.patch.13e2e19158bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45058#discussion_r210262851
X-GitHub-Login: jtojnar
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

It looks like it should be `share/menus/applications-merged`: https://specifications.freedesktop.org/menu-spec/menu-spec-latest.html#paths
