From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mt-940: fix build
Date: Sun, 11 Mar 2018 13:46:17 +0000
Message-ID: <36784.rc173655262@nixpkgs.nixlore.dev>
In-Reply-To: <36784.patch.2c895a1ccf33@nixpkgs.nixlore.dev>
References: <36784@nixpkgs.nixlore.dev> <36784.patch.2c895a1ccf33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36784#discussion_r173655262
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mt-940/default.nix b/pkgs/development/python-modules/mt-940/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "1dsf2di8rr0iw2vaz6dppalby3y7i8x2bl0qjqvaiqacjxxvwj65";
> +  };
> +
> +  patches = [
> +    ./no-coverage.patch
> +  ];
> +
> +  propagatedBuildInputs = [ pyyaml enum34 ];

enum34 is only needed for 2.7
