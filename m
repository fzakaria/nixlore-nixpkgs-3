From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: python: refreshing virtualenv section for venv
Date: Mon, 13 Jan 2020 11:21:58 +0000
Message-ID: <77569.rc365753555@nixpkgs.nixlore.dev>
In-Reply-To: <77569.rc365688544@nixpkgs.nixlore.dev>
References: <77569@nixpkgs.nixlore.dev> <77569.rc365688544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77569#discussion_r365753555
X-GitHub-Login: d-goldin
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

For me this is not necessary and it picks up locally installed libraries correctly. Could you double-check?
