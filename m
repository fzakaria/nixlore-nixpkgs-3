From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 01 Apr 2020 01:50:56 +0000
Message-ID: <61253.rc401311381@nixpkgs.nixlore.dev>
In-Reply-To: <61253.rc401310350@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.rc401310350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r401311381
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/machine-learning/resnet/default.nix b/pkgs/data/machine-learning/resnet/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenvNoCC, fetchurl }:
> +let
> +  srcs = {
> +    resnet50 = fetchurl {

followed lead from [mnist pkg](https://github.com/NixOS/nixpkgs/blob/076860e0340a5e4a909b9a710e186508b14d1c90/pkgs/data/machine-learning/mnist/default.nix), which was convenient for `tensorpack` as their [code unzips directly into memory](https://github.com/tensorpack/tensorpack/blob/031e698d3fa0c9afc60d981c3dbd0b1502e92e0c/tensorpack/dataflow/dataset/mnist.py#L31)
