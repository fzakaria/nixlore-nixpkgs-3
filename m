From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.block-io: fix incorrect dependency version
Date: Wed, 27 Feb 2019 13:07:46 +0000
Message-ID: <56462.rc260739001@nixpkgs.nixlore.dev>
In-Reply-To: <56462.patch.5032ce45e3a7@nixpkgs.nixlore.dev>
References: <56462@nixpkgs.nixlore.dev> <56462.patch.5032ce45e3a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56462#discussion_r260739001
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/block-io/default.nix b/pkgs/development/python-modules/block-io/default.nix
> @@ -12,7 +12,13 @@ buildPythonPackage rec {
> [...]
> -    pycryptodome
> +    (pycryptodome.overrideAttrs (x: {
> +      src = fetchPypi {
> +        pname = "pycryptodome";
> +        version = "3.6.6";
> +        sha256 = "b3cb4af317d9b84f6df50f0cfa6840ba69556af637a83fd971537823e13d601a";
> +      };
> +    }))

We can't do that for Python packages. You should instead patch the source.
