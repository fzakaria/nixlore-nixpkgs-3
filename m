From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tinycss2: 0.6.1 -> 1.0.2
Date: Sun, 14 Apr 2019 01:37:42 +0000
Message-ID: <59425.rc275137607@nixpkgs.nixlore.dev>
In-Reply-To: <59425.patch.08ba4b4cb64b@nixpkgs.nixlore.dev>
References: <59425@nixpkgs.nixlore.dev> <59425.patch.08ba4b4cb64b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59425#discussion_r275137607
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinycss2/default.nix b/pkgs/development/python-modules/tinycss2/default.nix
> @@ -1,20 +1,23 @@
> [...]
> +    sha256 = "1kw84y09lggji4krkc58jyhsfj31w8npwhznr7lf19d0zbix09v4";
>    };
>  
> +  patches = [ ./remove-redundant-dependency.patch ];
> +
>    propagatedBuildInputs = [ webencodings ];
>  
>    checkInputs = [ pytest pytestrunner pytestcov pytest-flake8 pytest-isort glibcLocales ];

```suggestion
  checkInputs = [ pytest pytestrunner pytestcov pytest-flake8 pytest-isort ];
```

And above too.
