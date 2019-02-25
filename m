From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fixes several broken python packages for python-unstable
Date: Mon, 25 Feb 2019 08:58:52 +0000
Message-ID: <56312.rc259727068@nixpkgs.nixlore.dev>
In-Reply-To: <56312.patch.8effff1dae1c@nixpkgs.nixlore.dev>
References: <56312@nixpkgs.nixlore.dev> <56312.patch.8effff1dae1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56312#discussion_r259727068
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
> @@ -1,21 +1,35 @@
> [...]
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "PyNaCl";
> +    sha256 = "0c6100edd16fefd1557da078c7a31e7b7d7a52ce39fdca2bec29d4f7b6e7600c";
>    };
>  
>    checkInputs = [ pytest hypothesis ];
>    propagatedBuildInputs = [ libsodium cffi six ];

Libsodium should actually not be propagated but I can do that separately.
