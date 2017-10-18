From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libroxml: init at 2.3.0 and osm2xmap: init at 2.0 c1f7b68
Date: Wed, 18 Oct 2017 21:14:45 +0000
Message-ID: <30068.rc145545289@nixpkgs.nixlore.dev>
In-Reply-To: <30068.patch.c8763ddc8720@nixpkgs.nixlore.dev>
References: <30068@nixpkgs.nixlore.dev> <30068.patch.c8763ddc8720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30068#discussion_r145545289
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9718,6 +9720,13 @@ with pkgs;
> [...]
>    libyamlcpp = callPackage ../development/libraries/libyaml-cpp { };
>  
> +  libyamlcpp_0_3 = pkgs.libyamlcpp.overrideAttrs (oldAttrs: rec {
> +    src = pkgs.fetchurl {
> +      url = "https://github.com/jbeder/yaml-cpp/archive/release-0.3.0.tar.gz";
> +      sha256 = "12aszqw6svwlnb6nzhsbqhz3c7vnd5ahd0k6xlj05w8lm83hx3db";
> +      };
> +    });

indentation
