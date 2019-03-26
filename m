From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.isort: 4.3.4 -> 4.3.15
Date: Tue, 26 Mar 2019 12:44:58 +0000
Message-ID: <56884.rc269082307@nixpkgs.nixlore.dev>
In-Reply-To: <56884.patch.f61ed7f4cdf6@nixpkgs.nixlore.dev>
References: <56884@nixpkgs.nixlore.dev> <56884.patch.f61ed7f4cdf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56884#discussion_r269082307
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/isort/default.nix b/pkgs/development/python-modules/isort/default.nix
> @@ -1,22 +1,24 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "1y0yfv56cqyh9wyg7kxxv9y5wmfgcq18n7a49mp7xmzka2bhxi5r";
> +    sha256 = "1v6lapqhc33rxr9698lqjyb49fis27i42p3ymngrw95py3qf7y08";
>    };
>  
> -  propagatedBuildInputs = lib.optional isPy27 futures;
> +  propagatedBuildInputs = lib.optional isPy27 [ futures backports_functools_lru_cache ];

```suggestion
  propagatedBuildInputs = lib.optionals isPy27 [ futures backports_functools_lru_cache ];
```
