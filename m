From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: pint: init at 0.7.2
Date: Mon, 14 Nov 2016 18:43:30 +0000
Message-ID: <20396.rc87864785@nixpkgs.nixlore.dev>
In-Reply-To: <20396.rc87758842@nixpkgs.nixlore.dev>
References: <20396@nixpkgs.nixlore.dev> <20396.rc87758842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20396#discussion_r87864785
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14909,6 +14909,20 @@ in {
> [...]
> +
> +    meta = {
> +      description = "Physical quantities module";
> +      license = licenses.bsd3;
> +    };
> +
> +    src = pkgs.fetchurl {
> +      url = "https://pypi.python.org/packages/c5/e5/1c317a30e51810d6ac1d744a6c232569c5a06d4478bdd20c2f0614d117e7/Pint-0.7.2.tar.gz";

Sorry I forgot the uppercase for ”Pint” in the archive name. I have tested the following and it works perfectly:

``` bash
$ nix-prefetch-url mirror://pypi/p/pint/Pint-0.7.2.tar.gz
downloading ‘https://pypi.io/packages/source/p/pint/Pint-0.7.2.tar.gz’... [18/146 KiB, 5.5 KiB/s]
path is ‘/nix/store/cis1svyzvs6jzgmf5417fpvxa8mkyypv-Pint-0.7.2.tar.gz’
1bbp5s34gcb9il2wyz4spznshahwbjvwi5bhjm7bnxk358spvf9q
```

Those urls are not the ones you find in the pypi webpage, but the work perfectly and do not need to be changed when the derivation is updated.
