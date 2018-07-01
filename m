From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sun, 01 Jul 2018 22:22:25 +0000
Message-ID: <42807.rc199363533@nixpkgs.nixlore.dev>
In-Reply-To: <42807.patch.cf8de8022ecc@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev> <42807.patch.cf8de8022ecc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#discussion_r199363533
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "onnx";
> +  version = "1.2.2";
> +
> +  propagatedBuildInputs = [ protobuf ];
> +
> +  buildInputs = [ cmake numpy mypy typing-extensions ] ;

Why is `mypy` needed? `numpy` and `typing-extensions` probably belong into `propagatedBuildInputs` and `cmake` into `nativeBuildInputs`.
