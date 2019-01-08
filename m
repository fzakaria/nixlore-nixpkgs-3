From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openra with extra mods
Date: Tue, 08 Jan 2019 23:11:38 +0000
Message-ID: <53300.rc246194210@nixpkgs.nixlore.dev>
In-Reply-To: <53300.rc246154388@nixpkgs.nixlore.dev>
References: <53300@nixpkgs.nixlore.dev> <53300.rc246154388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53300#discussion_r246194210
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/default.nix b/pkgs/games/openra/default.nix
> @@ -1,79 +1,70 @@
> [...]
> -  doCheck = true;
> -
> -  #TODO: check
> -  checkTarget = "nunit test";
> +  } // args)));
>  
> -  installTargets = [ "install" "install-linux-icons" "install-linux-desktop" "install-linux-appdata" "install-linux-mime" "install-man-page" ];
> +in rec {

Right, since they are now in their own namespace `openraPackages`, that attrset should also be marked with `recurseIntoAttrs` in order for `nix-env` to see them. I tested it and they can now be found, thank you!
