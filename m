From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nixpkgs: init at 0.2.2
Date: Fri, 28 Sep 2018 04:04:28 +0000
Message-ID: <47169.rc221136714@nixpkgs.nixlore.dev>
In-Reply-To: <47169.patch.c73048605ca1@nixpkgs.nixlore.dev>
References: <47169@nixpkgs.nixlore.dev> <47169.patch.c73048605ca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47169#discussion_r221136714
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8247,6 +8247,24 @@ in {
> [...]
> +    disabled = ! pythonAtLeast "3.5";
> +    pname = "nixpkgs";
> +    version = "0.2.1";
> +    src = fetchPypi {
> +      inherit pname version;
> +      sha256 = "0xrdk3n0jh8gwqflw9f4pj5dj43kq7ihdarmy396f95a353grp96";
> +    };
> +    buildInputs = with pkgs.python3Packages; [ pbr ];

Don't reference python inputs by using `pkgs.python3Packages` since `python3Packages` may be pointing at a package set for a different interpreter.
This would break the following code: `python35.withPackages(ps: [ ps.nixpkgs ])` since this would mix dependencies from python3.5 and python3.6.

The `self` variable is pointing at the correct package set for a given interpreter so use `buildInputs = with self [ pbr ]` instead.
