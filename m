From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add flexmock, sqlalchemy-utils, pgpy, and py-gfm
Date: Tue, 04 Dec 2018 18:17:34 +0000
Message-ID: <50328.rc238779517@nixpkgs.nixlore.dev>
In-Reply-To: <50328.patch.23dd4d33d707@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev> <50328.patch.23dd4d33d707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328#discussion_r238779517
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgpy/default.nix b/pkgs/development/python-modules/pgpy/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "0.4.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "04412dddd6882ac0c5d5daf4326c28d481421851a68e25e7ac8e06cc9dc2b902";
> +  };
> +
> +  propogatedBuildInputs = [ cryptography pyasn1 six singledispatch ];

See https://github.com/SecurityInnovation/PGPy/blob/f1c3d68e32c334f5aa14c34580925e97f17f4fde/setup.py#L36
> only depend on enum34 if Python is older than 3.4

We can constrain the addition of that with
```suggestion
  propogatedBuildInputs = [ cryptography pyasn1 six singledispatch ] ++ lib.optional (pythonOlder "3.4") enum34;
```
