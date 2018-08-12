From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sun, 12 Aug 2018 14:15:38 +0000
Message-ID: <42807.rc209456812@nixpkgs.nixlore.dev>
In-Reply-To: <42807.patch.344b2ac638b9@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev> <42807.patch.344b2ac638b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#discussion_r209456812
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mxnet/default.nix b/pkgs/development/python-modules/mxnet/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +buildPythonPackage rec {
> +  inherit (mxnet) name version src meta;
> +
> +  propagatedBuildInputs = [ mxnet requests numpy graphviz onnx ];
> +
> +  LD_LIBRARY_PATH = lib.makeLibraryPath [ mxnet ];
> +
> +  doCheck = !isPy3k;

Can you add a comment with the reason?
