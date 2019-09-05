From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.labelbox: init at 2.1
Date: Thu, 05 Sep 2019 03:09:53 +0000
Message-ID: <68097.rc321058120@nixpkgs.nixlore.dev>
In-Reply-To: <68097.patch.4791521864c6@nixpkgs.nixlore.dev>
References: <68097@nixpkgs.nixlore.dev> <68097.patch.4791521864c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68097#discussion_r321058120
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/labelbox/default.nix b/pkgs/development/python-modules/labelbox/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, idna
> +, jinja2
> +, markupsafe
> +, numpy
> +, pillow
> +, pyparsing
> +, rasterio
> +, requests

i would remove all the inputs you dont need, in this case you should just need `lib, buildPythonPackage, fetchPypi, requests`
