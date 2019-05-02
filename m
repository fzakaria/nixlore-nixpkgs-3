From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Some python libraries, mostly scrapying-related
Date: Thu, 02 May 2019 20:01:36 +0000
Message-ID: <60775.rc280574549@nixpkgs.nixlore.dev>
In-Reply-To: <60775.rc280498177@nixpkgs.nixlore.dev>
References: <60775@nixpkgs.nixlore.dev> <60775.rc280498177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60775#discussion_r280574549
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scrapinghub/default.nix b/pkgs/development/python-modules/scrapinghub/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "08yhx88ihfhq4snywq9hjy9l6y0cm51cwnb69hc2f0k5qayfpqlh";
> +  };
> +
> +  propagatedBuildInputs = [ requests retrying six ];
> +
> +  # Prevent unicode decoding error in setup.py

probably you wrote these expressions while using an older Nixpkgs (18.09)
