From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make python interpreters manylinux aware
Date: Mon, 16 Dec 2019 12:46:54 +0000
Message-ID: <75757.rc358213444@nixpkgs.nixlore.dev>
In-Reply-To: <75757.patch.5a1c9367de01@nixpkgs.nixlore.dev>
References: <75757@nixpkgs.nixlore.dev> <75757.patch.5a1c9367de01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75757#discussion_r358213444
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -234,8 +242,7 @@ in with passthru; stdenv.mkDerivation ({
>          ln -s $out/lib/${libPrefix}/pdb.py $out/bin/pdb${sourceVersion.major}.${sourceVersion.minor}
>          ln -s $out/share/man/man1/{python2.7.1.gz,python.1.gz}
>  
> -        # Python on Nix is not manylinux1 compatible. https://github.com/NixOS/nixpkgs/issues/18484
> -        echo "manylinux1_compatible=False" >> $out/lib/${libPrefix}/_manylinux.py
> +        ln -s ${manyLinux} $out/lib/${libPrefix}/_manylinux.py

```suggestion
        ln -s ${./_manylinux.py} $out/lib/${libPrefix}/_manylinux.py
```
Since the file has no dynamic components, it could be copied into nixpkgs.
