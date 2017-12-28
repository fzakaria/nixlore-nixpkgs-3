From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.chainer: init at 3.2.0
Date: Thu, 28 Dec 2017 08:04:01 +0000
Message-ID: <33123.rc158909920@nixpkgs.nixlore.dev>
In-Reply-To: <33123.patch.05573d3e0675@nixpkgs.nixlore.dev>
References: <33123@nixpkgs.nixlore.dev> <33123.patch.05573d3e0675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33123#discussion_r158909920
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "cudatoolkit-${cudatoolkit.majorVersion}-nccl-${version}";
> +  version = "1.3.4-1";
> +
> +  src = fetchFromGitHub {
> +    owner = "NVIDIA";
> +    repo = "nccl";
> +    rev = "649f04d07711440ec2699ce7ec1af4ab71d6dbf9";

You can use `rev = "v${version}";`
