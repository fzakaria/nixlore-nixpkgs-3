From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make python interpreters manylinux aware
Date: Mon, 16 Dec 2019 13:02:20 +0000
Message-ID: <75757.rc358219590@nixpkgs.nixlore.dev>
In-Reply-To: <75757.rc358213444@nixpkgs.nixlore.dev>
References: <75757@nixpkgs.nixlore.dev> <75757.rc358213444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75757#discussion_r358219590
X-GitHub-Login: andir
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

I think that duplication is an unfortunate result of the duplicated python build expressions. I have the feeling that this duplication is still okay. If there would be yet another we should think of a solution. Also newer manylinux specifications might not be valid for python2.

Regardless of that I think we should use `cp` instead of `ln` since otherwise we create a depenency on a single file output for everything that depends on python while it might as well be copied in there.
