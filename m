From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pylint: 2.2.3 -> 2.3.1
Date: Sat, 18 May 2019 18:29:59 +0000
Message-ID: <61648.rc285351938@nixpkgs.nixlore.dev>
In-Reply-To: <61648.patch.ac4bce925e7f@nixpkgs.nixlore.dev>
References: <61648@nixpkgs.nixlore.dev> <61648.patch.ac4bce925e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61648#discussion_r285351938
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astroid/default.nix b/pkgs/development/python-modules/astroid/default.nix
> @@ -5,19 +5,18 @@
> [...]
> -    sha256 = "08hz675knh4294bancdapql392fmbjyimhbyrmfkz1ka7l035c1m";
> +    sha256 = "1x5c8fiqa18frwwfdsw41lpqsyff3w4lxvjx9d5ccs4zfkhy2q35";
>    };
>  
>    # From astroid/__pkginfo__.py
> -  propagatedBuildInputs = [ lazy-object-proxy six wrapt ]
> -    ++ lib.optional (pythonOlder "3.5") typing
> -    ++ lib.optional (pythonOlder "3.7" && !isPyPy) typed-ast;

typed-ast is still [restricted to cython](https://github.com/PyCQA/astroid/compare/astroid-2.1.0...astroid-2.2.5#diff-1e8a54c814195e2e0b781b5c41b2bf58R33), can you add this back?
```nix
 ++ lib.optional (!isPyPy) typed-ast
```
Besides that, LGTM
