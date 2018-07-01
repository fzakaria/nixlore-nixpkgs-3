From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sun, 01 Jul 2018 22:26:39 +0000
Message-ID: <42807.rc199363609@nixpkgs.nixlore.dev>
In-Reply-To: <42807.patch.cf8de8022ecc@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev> <42807.patch.cf8de8022ecc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#discussion_r199363609
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildInputs = [ cmake numpy mypy typing-extensions ] ;
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1kyj0ivxdbi86mkq78wwm8hbgvl24xn5w8r1fvb5grd8md36xl4g";
> +  };
> +
> +  # FIXME: Workaround 'ERROR: file not found: onnx/examples'. Maybe one shold
> +  # try `fetchgit` instead of `fetchPypi`.

https://github.com/onnx/onnx/pull/1165
