From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add flexmock, sqlalchemy-utils, pgpy, and py-gfm
Date: Fri, 16 Nov 2018 13:13:31 +0000
Message-ID: <50328.rc234198940@nixpkgs.nixlore.dev>
In-Reply-To: <50328.patch.23dd4d33d707@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev> <50328.patch.23dd4d33d707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328#discussion_r234198940
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgpy/default.nix b/pkgs/development/python-modules/pgpy/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "0.4.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "04412dddd6882ac0c5d5daf4326c28d481421851a68e25e7ac8e06cc9dc2b902";
> +  };
> +
> +  buildInputs = [ cryptography pyasn1 six singledispatch ];

```suggestion
  propagatedBuildInputs = [ cryptography pyasn1 six singledispatch ];
```
