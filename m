From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.block-io: init at 1.1.8
Date: Sat, 07 Jul 2018 14:07:15 +0000
Message-ID: <42619.rc200813266@nixpkgs.nixlore.dev>
In-Reply-To: <42619.rc199073134@nixpkgs.nixlore.dev>
References: <42619@nixpkgs.nixlore.dev> <42619.rc199073134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42619#discussion_r200813266
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/block-io/default.nix b/pkgs/development/python-modules/block-io/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1sycnwpbhmzr487sc4cgj5nxvpzmn29ii122lm82avyfbbghz7g1";
> +  };
> +
> +  patches = [
> +    ./patch-pycrypto

Please do that and then best use `fetchpatch` here.
