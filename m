From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] added pythonPackages.tensorboardX
Date: Fri, 26 Jun 2020 10:07:40 +0000
Message-ID: <52939.rc446093087@nixpkgs.nixlore.dev>
In-Reply-To: <52939.patch.0c5e60202961@nixpkgs.nixlore.dev>
References: <52939@nixpkgs.nixlore.dev> <52939.patch.0c5e60202961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52939#discussion_r446093087
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboardx/default.nix b/pkgs/development/python-modules/tensorboardx/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  propagatedBuildInputs = [ numpy protobuf six ];
> +
> +  postPatch=''
> +    substituteInPlace tests/test_visdom.py --replace test_TorchVis _skip_test_TorchVis
> +    substituteInPlace tests/test_onnx_graph.py --replace test_onnx_graph _skip_test_onnx_graph
> +    '';
> +
> +  meta = {

```suggestion
  meta = with lib; {
```

And then cut off `lib.` on `license`, `maintainers` and `platforms`.
