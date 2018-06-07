From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dylibbundler: init
Date: Thu, 07 Jun 2018 01:28:13 +0000
Message-ID: <41517.rc193604489@nixpkgs.nixlore.dev>
In-Reply-To: <41517.patch.c7520b66702b@nixpkgs.nixlore.dev>
References: <41517@nixpkgs.nixlore.dev> <41517.patch.c7520b66702b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41517#discussion_r193604489
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dylibbundler/default.nix b/pkgs/tools/misc/dylibbundler/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src  = fetchFromGitHub {
> +    owner  = "auriamg";
> +    repo   = "/macdylibbundler";
> +    rev    = "a59987097d970d45473ae3383cec9c8f78cf556c";
> +    sha256 = "13pqzlm6lhbndw1ij3bpkhcl5va519552hfavff7pyifgk6liz6z";
> +  };
> +
> +  installPhase = ''

We should use the provided install phase:

https://github.com/auriamg/macdylibbundler/blob/master/Makefile#L19
