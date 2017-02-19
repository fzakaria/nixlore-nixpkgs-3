From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PyZufall: init at 0.13.2
Date: Sun, 19 Feb 2017 07:49:59 +0000
Message-ID: <22981.rc101911025@nixpkgs.nixlore.dev>
In-Reply-To: <22981.patch.45588a7a7c97@nixpkgs.nixlore.dev>
References: <22981@nixpkgs.nixlore.dev> <22981.patch.45588a7a7c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22981#discussion_r101911025
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzufall/default.nix b/pkgs/development/python-modules/pyzufall/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "mirror://pypi/${builtins.substring 0 1 pname}/${pname}/${name}.tar.gz";
> +    sha256 = "1jffhi20m82fdf78bjhncbdxkfzcskrlipxlrqq9741xdvrn14b5";
> +  };
> +
> +  # Cannot build wheel otherwise (zip 1980 issue)

Odd, this is the second PR this week where someone had to do this.
