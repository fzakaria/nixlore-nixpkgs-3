From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs: msgpack changes and neovim update
Date: Sat, 10 Feb 2018 13:27:24 +0000
Message-ID: <34809.rc167398943@nixpkgs.nixlore.dev>
In-Reply-To: <34809.patch.b020aef13aaf@nixpkgs.nixlore.dev>
References: <34809@nixpkgs.nixlore.dev> <34809.patch.b020aef13aaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34809#discussion_r167398943
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msgpack/default.nix b/pkgs/development/python-modules/msgpack/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    name = "${pname}-${version}";
> +
> +    src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "13ckbs2qc4dww7fddnm9cw116j4spgxqab49ijmj6jr178ypwl80";
> +    };
> +
> +    propagatedBuildInputs = [ ];

If it's empty, you can leave it out completely.
