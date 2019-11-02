From: "jm2dev" <jm2dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/python: add pytest-bdd module.
Date: Sat, 02 Nov 2019 00:25:44 +0000
Message-ID: <72495.rc341789321@nixpkgs.nixlore.dev>
In-Reply-To: <72495.rc341779803@nixpkgs.nixlore.dev>
References: <72495@nixpkgs.nixlore.dev> <72495.rc341779803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72495#discussion_r341789321
X-GitHub-Login: jm2dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-bdd/default.nix b/pkgs/development/python-modules/pytest-bdd/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1v5dazwmsz2rvhbwg1i4y9qnn0ch1yzflca9c7n93sq2f2603xiy";
> +  };
> +
> +  propagatedBuildInputs = [ glob2 Mako parse parse-type py pytest six ];
> +
> +  # Tests require extra dependencies
> +  doCheck = false;

After running the following command:

```
find pkgs/development/python-modules -name default.nix | xargs grep doCheck | grep pytest
```

I suspect we really need that *doCheck = false*.
