From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: merge expressions of interpreters
Date: Wed, 02 Jan 2019 20:47:44 +0000
Message-ID: <53123.rc244849662@nixpkgs.nixlore.dev>
In-Reply-To: <53123.patch.f665828fa374@nixpkgs.nixlore.dev>
References: <53123@nixpkgs.nixlore.dev> <53123.patch.f665828fa374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53123#discussion_r244849662
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/build-python-package-setuptools.nix b/pkgs/development/interpreters/python/build-python-package-setuptools.nix
> @@ -47,8 +47,8 @@ in attrs // {
>      if test -e setup.py; then
>        tmp_path=$(mktemp -d)
>        export PATH="$tmp_path/bin:$PATH"
> -      export PYTHONPATH="$tmp_path/${python.sitePackages}:$PYTHONPATH"
> -      mkdir -p $tmp_path/${python.sitePackages}
> +      export PYTHONPATH="$tmp_path/${python.pythonForBuild.sitePackages}:$PYTHONPATH"
> +      mkdir -p $tmp_path/${python.pythonForBuild.sitePackages}
>        ${bootstrapped-pip}/bin/pip install -e . --prefix $tmp_path >&2

Probably should be `python.pythonForBuild.bootstrapped-pip`. This will probably allow for https://github.com/NixOS/nixpkgs/pull/53123#discussion_r244846036 to be fixed.
