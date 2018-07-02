From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Mon, 02 Jul 2018 22:55:22 +0000
Message-ID: <42807.rc199642909@nixpkgs.nixlore.dev>
In-Reply-To: <42807.rc199363533@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev> <42807.rc199363533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#discussion_r199642909
X-GitHub-Login: sergei-mironov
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

Correct, mypy is probably a compile-time dep. Not sure about typing-extensions, but let it be propagated. Unfortunately, something is missing to produce types, but it is not critical. I put a fixme about that in the updated version of expression.

Edit: the warning text is `Failed to generate mypy stubs: No module named 'google.protobuf.compiler'`
