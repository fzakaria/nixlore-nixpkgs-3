From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fixes several broken python packages for python-unstable
Date: Sun, 24 Feb 2019 22:53:19 +0000
Message-ID: <56312.rc259645940@nixpkgs.nixlore.dev>
In-Reply-To: <56312.patch.bbf7666674ca@nixpkgs.nixlore.dev>
References: <56312@nixpkgs.nixlore.dev> <56312.patch.bbf7666674ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56312#discussion_r259645940
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gidgethub/default.nix b/pkgs/development/python-modules/gidgethub/default.nix
> @@ -15,24 +15,28 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "1ebe79cf80ad64cb78c880efc7f30ac664e18b80dfd18ee201bf8685cf029628";
> +    sha256 = "52119435ba73ddd5e697dae7bec8b93a048bc738720b81691ebd4b4d81d2d762";
>    };
>  
>    buildInputs = [ setuptools pytestrunner ];

```suggestion
  nativeBuildInputs = [ setuptools pytestrunner ];
```
