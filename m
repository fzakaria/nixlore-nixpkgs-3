From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastdtw: init at 0.3.4
Date: Mon, 03 Feb 2020 18:50:19 +0000
Message-ID: <78868.rc374276084@nixpkgs.nixlore.dev>
In-Reply-To: <78868.patch.de02a7f128a7@nixpkgs.nixlore.dev>
References: <78868@nixpkgs.nixlore.dev> <78868.patch.de02a7f128a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78868#discussion_r374276084
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastdtw/default.nix b/pkgs/development/python-modules/fastdtw/default.nix
> @@ -1,27 +1,38 @@
> [...]
>    ];
>  
> -  # Pypi's tarball doesn't contain tests
> -  doCheck = false;
>    pythonImportsCheck = [ "fastdtw.fastdtw" ];
> +  checkInputs = [ pytest pytestrunner ];
> +  preCheck = ''
> +    cd /build/source

this just puts you at the root of the src directory, instead move into the tests directory
```suggestion
    cd tests # avoid importing from local files
```
