From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prospector: init and 1.2.0 + dependencies
Date: Fri, 10 Jan 2020 17:36:34 +0000
Message-ID: <77424.rc365349378@nixpkgs.nixlore.dev>
In-Reply-To: <77424.patch.e96d9ae7b5ab@nixpkgs.nixlore.dev>
References: <77424@nixpkgs.nixlore.dev> <77424.patch.e96d9ae7b5ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77424#discussion_r365349378
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -966,6 +966,21 @@ in {
> [...]
> +          version = "0.4.1";
> +          src = fetchPypi {
> +            inherit pname version;
> +            sha256 = "0nhf8p37y008shd4f21bkj5pizv8q0l8cpagyyb8gr059d6gvvaf";
> +          };
> +        });
> +      };
> +

you can't override python package versions like this, it will break if a user imports another python package which also imports the normal pep8-naming
