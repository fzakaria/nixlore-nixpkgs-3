From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add pythonPackage.wrf-python
Date: Wed, 07 Nov 2018 15:59:43 +0000
Message-ID: <48835.rc231564787@nixpkgs.nixlore.dev>
In-Reply-To: <48835.patch.6dda7841bb94@nixpkgs.nixlore.dev>
References: <48835@nixpkgs.nixlore.dev> <48835.patch.6dda7841bb94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48835#discussion_r231564787
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wrf-python/default.nix b/pkgs/development/python-modules/wrf-python/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "1.2.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0maphsqfnrqpp52zz7xwcfjhw7y0fvq81mz91a9rfqvw0b2ww83m";
> +  };
> +  propagatedBuildInputs = [
> +    gfortran

Is `gfortran` needed for running the package? If is only a build requirement https://github.com/NCAR/wrf-python/blob/master/setup.py#L25-L45 then it should be specified in `buildInputs = [ ]`.
