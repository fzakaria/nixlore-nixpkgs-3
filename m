From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecos: init at 2.0.6
Date: Sat, 18 Aug 2018 16:10:34 +0000
Message-ID: <45292.rc211079986@nixpkgs.nixlore.dev>
In-Reply-To: <45292.rc211078994@nixpkgs.nixlore.dev>
References: <45292@nixpkgs.nixlore.dev> <45292.rc211078994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45292#discussion_r211079986
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/ecos/default.nix b/pkgs/development/libraries/science/math/ecos/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "embotech";
> +    repo = "ecos";
> +    rev = "v${version}";
> +    sha256 = "11v958j66wq30gxpjpkgl7n3rvla845lygz8fl39pgf1vk9sdyc7";
> +  };
> +
> +  doCheck = true;

I thought so too, but it's definitely not running the `checkPhase` if I omit this and run `nix-build . -A ecos`.  It defaults to true in the buildPythonPackage helper, but appears not to be true for the general stdenv?
