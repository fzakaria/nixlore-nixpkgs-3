From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: python: refreshing virtualenv section for venv
Date: Mon, 13 Jan 2020 08:43:19 +0000
Message-ID: <77569.rc365688544@nixpkgs.nixlore.dev>
In-Reply-To: <77569.patch.d69bfcd0b755@nixpkgs.nixlore.dev>
References: <77569@nixpkgs.nixlore.dev> <77569.patch.d69bfcd0b755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77569#discussion_r365688544
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1070,8 +1076,15 @@ stdenv.mkDerivation {
> [...]
> +    if [ -d "${venvDir}" ]; then
> +      echo "Skipping venv creation, '${venvDir}' already exists"
> +    else
> +      echo "Creating new venv environment in path: '${venvDir}'"
> +      ${pythonPackages.python.interpreter} -m venv "${venvDir}"
> +    fi
> +
> +    source "${venvDir}/bin/activate"

you'll probably want to add something like this if you want the packages installed by venv to be picked up by the interpreter:
```suggestion
    source "${venvDir}/bin/activate"
    # add venv dir to python search path for modules
    export PYTHONPATH=`pwd`/$venvDir/${python.sitePackages}/:$PYTHONPATH
```
