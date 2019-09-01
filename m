From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sfepy: init at 2019.2
Date: Sun, 01 Sep 2019 01:19:10 +0000
Message-ID: <67788.rc319740503@nixpkgs.nixlore.dev>
In-Reply-To: <67788.rc319685017@nixpkgs.nixlore.dev>
References: <67788@nixpkgs.nixlore.dev> <67788.rc319685017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67788#discussion_r319740503
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sfepy/default.nix b/pkgs/development/python-modules/sfepy/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    matplotlib
> +    pyparsing
> +    tables
> +    sympy
> +  ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} setup.py build_ext --inplace

Thanks for looking at this. I was mainly copying the [travis.yml](https://github.com/sfepy/sfepy/blob/master/.travis.yml#L59), but I think you have a better approach below.
