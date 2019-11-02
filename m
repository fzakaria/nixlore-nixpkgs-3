From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.cachy: 0.2.0 -> 0.3.0
Date: Sat, 02 Nov 2019 01:05:00 +0000
Message-ID: <72445.rc341792434@nixpkgs.nixlore.dev>
In-Reply-To: <72445.patch.31f8f7535d8b@nixpkgs.nixlore.dev>
References: <72445@nixpkgs.nixlore.dev> <72445.patch.31f8f7535d8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72445#discussion_r341792434
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
> @@ -29,11 +33,20 @@ let
> [...]
> +  # used for tests, can't be used directly for install because
> +  # it's missing a setup.py
> +  githubSrc = fetchFromGitHub {
> +    owner = "sdispater";
> +    repo = "poetry";
> +    rev = version;
> +    sha256 = "004s747wkil5f00r0vjff73r6vhlrrcnfan2k7pl7gyf62wfp02a";
> +  };

If needs must, I guess - at least both package fetches are based on the same `version` so they shouldn't diverge.
