From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.7.1
Date: Wed, 14 Feb 2018 22:19:46 +0000
Message-ID: <34980.rc168328600@nixpkgs.nixlore.dev>
In-Reply-To: <34980.patch.622a3df21d3e@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev> <34980.patch.622a3df21d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980#discussion_r168328600
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dkimpy/default.nix b/pkgs/development/python-modules/dkimpy/default.nix
> @@ -26,13 +26,17 @@ buildPythonApplication rec {
> [...]
> +    mv arcverify.py arcverify
> +    mv dkimsign.py dkimsign
> +    mv dkimverify.py dkimverify
> +    mv dknewkey.py dknewkey
> +    for f in $out/bin/*; do
> +      wrapProgram $f --prefix PYTHONPATH ":" $out/${python.sitePackages}/
> +    done
> +    popd

Why were these executables renamed in the first place? Is this done in other distributions too?
