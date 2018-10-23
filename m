From: "mhaselsteiner" <mhaselsteiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add pythonPackage.wrf-python
Date: Tue, 23 Oct 2018 07:12:58 +0000
Message-ID: <48835.rc227252198@nixpkgs.nixlore.dev>
In-Reply-To: <48835.rc227138700@nixpkgs.nixlore.dev>
References: <48835@nixpkgs.nixlore.dev> <48835.rc227138700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48835#discussion_r227252198
X-GitHub-Login: mhaselsteiner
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

Ok, thanks. I realized, when testing it again this caused my build to fail. Sorry, it's my first time contributing here..
