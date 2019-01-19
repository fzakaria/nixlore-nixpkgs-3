From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromGitHub: add goPackagePath similar to meta.homepage
Date: Sat, 19 Jan 2019 08:51:25 +0000
Message-ID: <49595.rc249239180@nixpkgs.nixlore.dev>
In-Reply-To: <49595.patch.1464612b3baf@nixpkgs.nixlore.dev>
References: <49595@nixpkgs.nixlore.dev> <49595.patch.1464612b3baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49595#discussion_r249239180
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -290,7 +291,7 @@ in
>          then { inherit rev fetchSubmodules; url = "${baseUrl}.git"; }
>          else ({ url = "${baseUrl}/archive/${rev}.tar.gz"; } // privateAttrs)
>        ) // passthruAttrs // { inherit name; };
> -  in fetcher fetcherArgs // { meta.homepage = baseUrl; inherit rev; };
> +  in fetcher fetcherArgs // { meta.homepage = baseUrl; inherit nakedUrl rev; };

I disagree with adding `nakedUrl`. It's a composition of some input values, which just happens to be useful for Go packages. Instead, make the individual values available and do the composition elsewhere (`pkgs/development/go-modules/generic/default.nix`).
