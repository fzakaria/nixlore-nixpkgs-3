From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.7.1
Date: Tue, 20 Mar 2018 21:23:59 +0000
Message-ID: <34980.rc175927387@nixpkgs.nixlore.dev>
In-Reply-To: <34980.rc175470101@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev> <34980.rc175470101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980#discussion_r175927387
X-GitHub-Login: leenaars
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

I removed it.
