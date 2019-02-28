From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mnist: init at 0.2.2
Date: Thu, 28 Feb 2019 14:29:12 +0000
Message-ID: <56518.rc261218477@nixpkgs.nixlore.dev>
In-Reply-To: <56518.patch.3097a72e58eb@nixpkgs.nixlore.dev>
References: <56518@nixpkgs.nixlore.dev> <56518.patch.3097a72e58eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56518#discussion_r261218477
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mnist/default.nix b/pkgs/development/python-modules/mnist/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "0m3vz9z7gay8nndid2784j95fzif502shfvik3f8mggvx6nlz4r4";
> +  };
> +
> +  propagatedBuildInputs = [
> +  numpy
> +  ] ++ lib.optionals (isPy27) [ mock ];
> +
> +  # There exist no tests

There are tests: https://github.com/datapythonista/mnist/tree/mnist-0.2.2/tests. However, they're probably not distributed on PyPI.
