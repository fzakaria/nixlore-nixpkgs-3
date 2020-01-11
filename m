From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.measurement: now python3 only
Date: Sat, 11 Jan 2020 22:08:13 +0000
Message-ID: <73122.rc365544554@nixpkgs.nixlore.dev>
In-Reply-To: <73122.rc364117186@nixpkgs.nixlore.dev>
References: <73122@nixpkgs.nixlore.dev> <73122.rc364117186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73122#discussion_r365544554
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/measurement/default.nix b/pkgs/development/python-modules/measurement/default.nix
> @@ -1,15 +1,26 @@
> [...]
>  
> -  propagatedBuildInputs = [ pbr six sympy ];
> +  postPatch = ''
> +    sed -i 's|use_scm_version=True|version="${version}"|' setup.py
> +  '';
> +
> +  checkInputs = [ pytest pytestrunner ];
> +  nativeBuildInputs = [ sphinx setuptools_scm ];

still part of setup_requires, I'm fine with this:

https://github.com/coddingtonbear/python-measurement/blob/43b243818e082c295d336dc2c7de23831f7c736e/setup.cfg#L27
```
setup_requires =
    setuptools_scm
    sphinx
    pytest-runner
```
