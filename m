From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prospector: init and 1.2.0 + dependencies
Date: Fri, 10 Jan 2020 17:45:49 +0000
Message-ID: <77424.rc365352873@nixpkgs.nixlore.dev>
In-Reply-To: <77424.rc365349378@nixpkgs.nixlore.dev>
References: <77424@nixpkgs.nixlore.dev> <77424.rc365349378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77424#discussion_r365352873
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

if you just want to use this as an application, then you can do something similar to https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/aws-sam-cli/default.nix in which it's not exported as a python module, thus able to have divergent package versions.

But prospector cannot be in python-packages if it needs a different package set
