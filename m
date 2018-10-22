From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add pythonPackage.wrf-python
Date: Mon, 22 Oct 2018 21:07:05 +0000
Message-ID: <48835.rc227138700@nixpkgs.nixlore.dev>
In-Reply-To: <48835.patch.6dda7841bb94@nixpkgs.nixlore.dev>
References: <48835@nixpkgs.nixlore.dev> <48835.patch.6dda7841bb94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48835#discussion_r227138700
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wrf-python/default.nix b/pkgs/development/python-modules/wrf-python/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0maphsqfnrqpp52zz7xwcfjhw7y0fvq81mz91a9rfqvw0b2ww83m";
> +  };
> +  buildInputs = [ gfortran ];
> +  propagatedBuildInputs = [
> +            setuptools
> +            wrapt
> +            numpy>=1.11

In nix you cannot specify version. We try to make everything use the latest version. `numpy>=1.11` -> `numpy`
