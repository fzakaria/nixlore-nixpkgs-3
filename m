From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.cachy: 0.2.0 -> 0.3.0
Date: Sun, 03 Nov 2019 19:48:55 +0000
Message-ID: <72445.rc341868791@nixpkgs.nixlore.dev>
In-Reply-To: <72445.rc341792434@nixpkgs.nixlore.dev>
References: <72445@nixpkgs.nixlore.dev> <72445.rc341792434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72445#discussion_r341868791
X-GitHub-Login: jonringer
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

the raw source of poetry can't be installed without a previous version of poetry, the github pull is just to get the tests.
