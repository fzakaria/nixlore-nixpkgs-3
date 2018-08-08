From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Wed, 08 Aug 2018 20:23:09 +0000
Message-ID: <44657.rc208722417@nixpkgs.nixlore.dev>
In-Reply-To: <44657.patch.3a56e314b85a@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev> <44657.patch.3a56e314b85a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#discussion_r208722417
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lz4/default.nix b/pkgs/development/python-modules/python-lz4/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    sha256 = "1vjfplj37jcw1mf8l810dv76dx0raia3ylgyfy7sfsb3g17brjq6";
> +  };
> +
> +  buildInputs = [ setuptools_scm pkgconfig ];
> +  checkInputs = [ pytest psutil ];
> +  propagatedBuildInputs = [] ++ lib.optional (pythonOlder "3.0") future;

`propagatedBuildInputs = lib.optionals (!isPy3k) future;`
