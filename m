From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.livelossplot: init at v0.5.0
Date: Sun, 23 Feb 2020 18:59:15 +0000
Message-ID: <77281.rc383029455@nixpkgs.nixlore.dev>
In-Reply-To: <77281.patch.43d6898ea2dd@nixpkgs.nixlore.dev>
References: <77281@nixpkgs.nixlore.dev> <77281.patch.43d6898ea2dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77281#discussion_r383029455
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/livelossplot/default.nix b/pkgs/development/python-modules/livelossplot/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "1gvs30ypqnqi9d9zwi0y74lrzxfngmcsb435w2mb8215rqfrgmr4";
> +  };
> +
> +  propagatedBuildInputs = [ matplotlib notebook ];
> +
> +  doCheck = false;
> +  # very heavy dependencies: Keras, Pytorch, Tensorflow, Poutyne, Neptune
> +  # (latter two not in Nixpkgs)

You mean that that's why you've disabled the tests? It might be beneficial to package those other dependencies as well for the sake of this. If you'll put all of those deps in `checkInputs`, users who'll just install this package won't download the heavy deps.
