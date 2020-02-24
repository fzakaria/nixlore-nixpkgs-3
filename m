From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.livelossplot: init at v0.5.0
Date: Mon, 24 Feb 2020 20:01:57 +0000
Message-ID: <77281.rc383484371@nixpkgs.nixlore.dev>
In-Reply-To: <77281.rc383029455@nixpkgs.nixlore.dev>
References: <77281@nixpkgs.nixlore.dev> <77281.rc383029455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77281#discussion_r383484371
X-GitHub-Login: bcdarwin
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

Pytorch would be possible, Tensorflow is going through lots of breakage and possibly the 1.15->2.x upgrade right now and Poutyne has a dependency on Visdom which is not easy to package (downloads a bunch of data).  Not sure about Neptune.
