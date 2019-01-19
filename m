From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromGitHub: add goPackagePath similar to meta.homepage
Date: Sat, 19 Jan 2019 21:03:33 +0000
Message-ID: <49595.rc249257331@nixpkgs.nixlore.dev>
In-Reply-To: <49595.rc249239180@nixpkgs.nixlore.dev>
References: <49595@nixpkgs.nixlore.dev> <49595.rc249239180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49595#discussion_r249257331
X-GitHub-Login: zimbatm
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

Agreed. `go get` has some heuristic to translate goPackagePath to URLs, I don't know how uniform that is. It would be better to detect the src.url in buildGoPackage.
