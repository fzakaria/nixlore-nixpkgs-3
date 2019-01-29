From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scikit-build: init at 0.8.1
Date: Tue, 29 Jan 2019 15:57:52 +0000
Message-ID: <54890.rc251895972@nixpkgs.nixlore.dev>
In-Reply-To: <54890.patch.c62202c2d8f4@nixpkgs.nixlore.dev>
References: <54890@nixpkgs.nixlore.dev> <54890.patch.c62202c2d8f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54890#discussion_r251895972
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-build/default.nix b/pkgs/development/python-modules/scikit-build/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  
> +  # Unable to find pytest-runner, so disabled.
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = http://scikit-build.org/;
> +    description = "Improved build system generator for CPython C/C++/Fortran/Cython extensions.";
> +    license = lib.licenses.mit;

```suggestion
    license = with lib.licenses; [ mit bsd2 ];
```
See https://github.com/scikit-build/scikit-build/blob/master/LICENSE. Also add a comment explaining why there are two.
