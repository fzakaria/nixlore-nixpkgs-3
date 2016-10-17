From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide `python` symlink for Python3
Date: Mon, 17 Oct 2016 12:25:48 +0000
Message-ID: <19554.rc83631757@nixpkgs.nixlore.dev>
In-Reply-To: <19554.rc83473771@nixpkgs.nixlore.dev>
References: <19554@nixpkgs.nixlore.dev> <19554.rc83473771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19554#discussion_r83631757
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/3.5/default.nix b/pkgs/development/interpreters/python/cpython/3.5/default.nix
> @@ -89,6 +89,9 @@ in stdenv.mkDerivation {
>  
>      # Python on Nix is not manylinux1 compatible. https://github.com/NixOS/nixpkgs/issues/18484
>      echo "manylinux1_compatible=False" >> $out/lib/${libPrefix}/_manylinux.py
> +
> +    # Use Python3 as default python
> +    ln -s "$out/bin/python3" "$out/bin/python"

I've made this change for all interpreter versions and also all binaries in /bin
164fd16749d6ca123d54efbee739a68dc4e06344
