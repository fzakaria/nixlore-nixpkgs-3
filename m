From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs: msgpack changes and neovim update
Date: Sat, 10 Feb 2018 11:27:50 +0000
Message-ID: <34809.rc167396394@nixpkgs.nixlore.dev>
In-Reply-To: <34809.patch.230b640ea612@nixpkgs.nixlore.dev>
References: <34809@nixpkgs.nixlore.dev> <34809.patch.230b640ea612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34809#discussion_r167396394
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10552,12 +10552,29 @@ in {
> [...]
> +      py.test
> +    '';
> +
> +    buildInputs = with self; [ pytest ];
> +    propagatedBuildInputs = with self; [ ];
> +  };
> +
> +  msgpack-transitional = buildPythonPackage rec {

We are moving Python expressions out of `pkgs/top-level/python-packages.nix` into `pkgs/development/python-modules/<module>/default.nix`.

Please move the expression there, and call it from `pkgs/top-level/python-packages.nix` using `callPackage ../development/python-modules/<package> { };`.
