From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libroxml: init at 2.3.0 and osm2xmap: init at 2.0 c1f7b68
Date: Tue, 17 Oct 2017 20:38:50 +0000
Message-ID: <30068.rc145249113@nixpkgs.nixlore.dev>
In-Reply-To: <30068.patch.c8763ddc8720@nixpkgs.nixlore.dev>
References: <30068@nixpkgs.nixlore.dev> <30068.patch.c8763ddc8720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30068#discussion_r145249113
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15891,6 +15893,15 @@ with pkgs;
> [...]
>  
> +  osm2xmap = callPackage ../applications/misc/osm2xmap {
> +    libyamlcpp = pkgs.libyamlcpp.overrideAttrs (oldAttrs: rec {
> +      src = pkgs.fetchurl {
> +        url = "https://github.com/jbeder/yaml-cpp/archive/release-0.3.0.tar.gz";
> +        sha256 = "12aszqw6svwlnb6nzhsbqhz3c7vnd5ahd0k6xlj05w8lm83hx3db";
> +      };
> +    });

I would rather add a dedicated `libyamlcpp_0_3` instead so everybody can use it.
