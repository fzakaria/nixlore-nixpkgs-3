From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.chainer: init at 3.2.0
Date: Thu, 28 Dec 2017 09:07:43 +0000
Message-ID: <33123.rc158915848@nixpkgs.nixlore.dev>
In-Reply-To: <33123.patch.05573d3e0675@nixpkgs.nixlore.dev>
References: <33123@nixpkgs.nixlore.dev> <33123.patch.05573d3e0675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33123#discussion_r158915848
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    cudatoolkit
> +  ];
> +
> +  BUILDDIR = "./";
> +  PREFIX = "$out";

This will set the `PREFIX` variable to literal `$out` string. The `out` variable needs to be interpolated somewhere, either by shell using `preInstall = ''export PREFIX="$out"'';`, or by make as suggested below. Correctly setting the variable will also allow you to get rid of the `postInstall` section.
