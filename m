From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Sun, 12 Aug 2018 14:41:46 +0000
Message-ID: <42807.rc209457669@nixpkgs.nixlore.dev>
In-Reply-To: <42807.rc209456812@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev> <42807.rc209456812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#discussion_r209457669
X-GitHub-Login: sergei-mironov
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

Don't know the exact reason, it is from the original expression. I opportunistically remove this block now. Will be able to check it carefully in a few days.
