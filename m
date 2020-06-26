From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added pythonPackages.tensorboardX
Date: Fri, 26 Jun 2020 10:07:01 +0000
Message-ID: <52939.rc446092786@nixpkgs.nixlore.dev>
In-Reply-To: <52939.patch.0c5e60202961@nixpkgs.nixlore.dev>
References: <52939@nixpkgs.nixlore.dev> <52939.patch.0c5e60202961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52939#discussion_r446092786
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboardx/default.nix b/pkgs/development/python-modules/tensorboardx/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  postPatch=''
> +    substituteInPlace tests/test_visdom.py --replace test_TorchVis _skip_test_TorchVis
> +    substituteInPlace tests/test_onnx_graph.py --replace test_onnx_graph _skip_test_onnx_graph
> +    '';
> +
> +  meta = {
> +    description = "Library for writing tensorboard-compatible logs";
> +    homepage = https://github.com/lanpa/tensorboard-pytorch;

The URL needs to be quoted as per RFC 45: https://github.com/NixOS/rfcs/blob/master/rfcs/0045-deprecate-url-syntax.md
