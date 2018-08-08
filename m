From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sortedcontainers: 1.5.7 -> 2.0.4
Date: Wed, 08 Aug 2018 08:44:28 +0000
Message-ID: <44653.rc208502209@nixpkgs.nixlore.dev>
In-Reply-To: <44653.patch.5d485b34eed2@nixpkgs.nixlore.dev>
References: <44653@nixpkgs.nixlore.dev> <44653.patch.5d485b34eed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44653#discussion_r208502209
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sortedcontainers/default.nix b/pkgs/development/python-modules/sortedcontainers/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "607294c6e291a270948420f7ffa1fb3ed47384a4c08db6d1e9c92d08a6981982";
> +  };
> +
> +  # tries to run tests for all python versions and uses virtualenv weirdly
> +  doCheck = false;
> +  #buildInputs = with self; [ tox nose ];

That's not true.
```
checkPhase = ''
  py.test
''
```
should suffice.
