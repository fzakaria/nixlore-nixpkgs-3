From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PyZufall: init at 0.13.2
Date: Sun, 19 Feb 2017 08:02:17 +0000
Message-ID: <22981.rc101911218@nixpkgs.nixlore.dev>
In-Reply-To: <22981.patch.45588a7a7c97@nixpkgs.nixlore.dev>
References: <22981@nixpkgs.nixlore.dev> <22981.patch.45588a7a7c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22981#discussion_r101911218
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyzufall/default.nix b/pkgs/development/python-modules/pyzufall/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://pypi/${builtins.substring 0 1 pname}/${pname}/${name}.tar.gz";
> +    sha256 = "1jffhi20m82fdf78bjhncbdxkfzcskrlipxlrqq9741xdvrn14b5";
> +  };
> +
> +  # Cannot build wheel otherwise (zip 1980 issue)
> +  SOURCE_DATE_EPOCH=315532800;

I just tested and didn't need this, so please remov
