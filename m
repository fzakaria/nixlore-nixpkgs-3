From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.secretstorage: 2.3.1 -> 3.1.0
Date: Wed, 12 Dec 2018 14:16:53 +0000
Message-ID: <51904.rc241029766@nixpkgs.nixlore.dev>
In-Reply-To: <51904.rc241008381@nixpkgs.nixlore.dev>
References: <51904@nixpkgs.nixlore.dev> <51904.rc241008381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51904#discussion_r241029766
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jeepney/default.nix b/pkgs/development/python-modules/jeepney/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0w1w1rawl9k4lx91w16d19kbmf1349mhy8ph8x3w0qp1blm432b0";
> +  };
> +
> +  checkInputs = [
> +    pytest
> +    testpath
> +    tornado_4

> Where is this requirement specified?

My mistake, this should be `tornado` and a `propagatedBuildInputs`.
Seems to be a sort of integration https://gitlab.com/takluyver/jeepney/blob/master/docs/integrate.rst

> It's really sad to see people adding different versions of python packages to python-packages.nix again and again. (I know it wasn't you).

With enough frequency we should probably add a check to OfBorg for it.
