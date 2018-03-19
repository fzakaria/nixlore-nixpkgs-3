From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.7.1
Date: Mon, 19 Mar 2018 15:11:22 +0000
Message-ID: <34980.rc175470101@nixpkgs.nixlore.dev>
In-Reply-To: <34980.patch.622a3df21d3e@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev> <34980.patch.622a3df21d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980#discussion_r175470101
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dkimpy/default.nix b/pkgs/development/python-modules/dkimpy/default.nix
> @@ -26,13 +23,17 @@ buildPythonApplication rec {
> [...]
> +    pushd $out/bin
> +    mv arcsign.py arcsign
> +    mv arcverify.py arcverify
> +    mv dkimsign.py dkimsign
> +    mv dkimverify.py dkimverify
> +    mv dknewkey.py dknewkey
> +    for f in $out/bin/*; do
> +      wrapProgram $f --prefix PYTHONPATH ":" $out/${python.sitePackages}/

Is this wrapping necessary? The binaries should be wrapped by default.
