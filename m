From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init openra-mods
Date: Wed, 02 Jan 2019 01:53:05 +0000
Message-ID: <53163.rc244654532@nixpkgs.nixlore.dev>
In-Reply-To: <53163.rc244653253@nixpkgs.nixlore.dev>
References: <53163@nixpkgs.nixlore.dev> <53163.rc244653253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53163#discussion_r244654532
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20807,6 +20807,14 @@ in
> [...]
>  
> +  openra-mods = builtins.listToAttrs (map (attrs: {
> +    inherit (attrs.mod) name;
> +    value = callPackage ../games/openra-mods ({
> +      lua = lua5_1;
> +      inherit (gnome3) zenity;
> +    } // attrs);
> +  }) (import ../games/openra-mods/mods.nix { inherit fetchFromGitHub; }));

I considered it, but it will complicate the generic mod package definition, because it is structured around having a mod with an engine. I can try to make the mod optional and adding a bunch of conditionals, but if that becomes to unwieldy, I will keep it as is.
