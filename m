From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python: add pythonRemoveTestsDirHook
Date: Mon, 02 Mar 2020 18:37:17 +0000
Message-ID: <81538.rc386573907@nixpkgs.nixlore.dev>
In-Reply-To: <81538.patch.8cb9a57674cf@nixpkgs.nixlore.dev>
References: <81538@nixpkgs.nixlore.dev> <81538.patch.8cb9a57674cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81538#discussion_r386573907
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-remove-tests-dir-hook.sh b/pkgs/development/interpreters/python/hooks/python-remove-tests-dir-hook.sh
> @@ -0,0 +1,15 @@
> [...]
> +    echo "Executing pythonRemoveTestsDir"
> +
> +    rm -rf $out/@pythonSitePackages@/tests
> +
> +    echo "Finished executing pythonRemoveTestsDir"
> +}
> +
> +if [ -z "${dontRemoveTestsDir-}" ]; then

`dontUsePythonRemoveTestsDir` not very short but consistent
