From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.diofant: init at 0.10.0
Date: Sat, 27 Jul 2019 10:33:37 +0000
Message-ID: <65234.rc307961327@nixpkgs.nixlore.dev>
In-Reply-To: <65234.patch.c32c6d8ec9be@nixpkgs.nixlore.dev>
References: <65234@nixpkgs.nixlore.dev> <65234.patch.c32c6d8ec9be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65234#discussion_r307961327
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diofant/default.nix b/pkgs/development/python-modules/diofant/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    inherit version;
> +    pname = "Diofant";
> +    sha256 = "0qjg0mmz2cqxryr610mppx3virf1gslzrsk24304502588z53v8w";
> +  };
> +
> +  checkInputs = [ glibcLocales pytestrunner ];
> +  nativeBuildInputs = [ pytestrunner setuptools_scm ];
> +  propagatedBuildInputs = [ mpmath isort strategies ];

I don't see `isort` declared as a runtime dep 
* https://github.com/diofant/diofant/blob/v0.10.0/setup.cfg#L37
