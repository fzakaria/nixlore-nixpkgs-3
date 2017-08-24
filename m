From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add matrix-python-sdk (pypi: matrix-client)
Date: Thu, 24 Aug 2017 16:08:08 +0000
Message-ID: <28538.rc135059793@nixpkgs.nixlore.dev>
In-Reply-To: <28538.patch.b854e83183ab@nixpkgs.nixlore.dev>
References: <28538@nixpkgs.nixlore.dev> <28538.patch.b854e83183ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28538#discussion_r135059793
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrix-client/default.nix b/pkgs/development/python-modules/matrix-client/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "15kx5px26hwr0sxpyjk4w61fjnabg1b57hwys1nyarc0jx4qjhiq";
> +  };
> +
> +  buildInputs = with pythonPackages; [ requests ];

This should be propagated, I think.
