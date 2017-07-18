From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Tue, 18 Jul 2017 06:59:01 +0000
Message-ID: <24986.rc127895372@nixpkgs.nixlore.dev>
In-Reply-To: <24986.rc127648655@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.rc127648655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r127895372
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +  src = fetchurl {
> +    url = "https://launchpad.net/onboard/${majorVersion}/${version}/+download/${name}.tar.gz";
> +    sha256 = "01cae1ac5b1ef1ab985bd2d2d79ded6fc99ee04b1535cc1bb191e43a231a3865";
> +  };
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [

The Python libraries should be in `propagatedBuildInputs`. Executables that you need during runtime need to be added to `PATH`. Libraries you need during runtime need to be added to `LD_LIBRARY_PATH`, or preferably hardcoded in your package.
