From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.limnoria: Add optional dependencies and enable tests
Date: Sat, 28 Nov 2020 05:36:53 +0000
Message-ID: <84989.rc531900994@nixpkgs.nixlore.dev>
In-Reply-To: <84989.patch.4eb11fee51fd@nixpkgs.nixlore.dev>
References: <84989@nixpkgs.nixlore.dev> <84989.patch.4eb11fee51fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84989#discussion_r531900994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
> @@ -15,10 +24,28 @@ buildPythonPackage rec {
>  
>    patchPhase = ''
>      sed -i 's/version=version/version="${version}"/' setup.py
> +
> +    # Unix's test suite assumes /bin/ls and /boot exists
> +    sed -i 's#/bin/ls#ls#' plugins/Unix/test.py
> +    sed -i 's#boot#bin#' plugins/Unix/test.py

```suggestion
    sed -i 's|/bin/ls|ls|' plugins/Unix/test.py
    sed -i 's|boot|bin|' plugins/Unix/test.py
```
Did not test this but using the comment character is not a great choice.
