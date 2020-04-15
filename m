From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: Fix build with python on macOS
Date: Wed, 15 Apr 2020 10:31:43 +0000
Message-ID: <85287.rc408742204@nixpkgs.nixlore.dev>
In-Reply-To: <85287.patch.6e92ea181853@nixpkgs.nixlore.dev>
References: <85287@nixpkgs.nixlore.dev> <85287.patch.6e92ea181853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85287#discussion_r408742204
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gpgme/default.nix b/pkgs/development/libraries/gpgme/default.nix
> @@ -49,6 +49,15 @@ stdenv.mkDerivation rec {
>  
>    postPatch =''
>      substituteInPlace ./configure --replace /usr/bin/file ${file}/bin/file
> +  ''
> +  # Apply only on Darwin to save rebuilds on Linux
> +     + lib.optionalString stdenv.isDarwin ''
> +    sed -i "s/LD_LIBRARY_PATH/@shlibpath_var@/" lang/python/tests/Makefile.in
> +    sed -i "s/ac_subst_vars='/ac_subst_vars='shlibpath_var\n/" configure

It would be nice to also send this one upstream: https://dev.gnupg.org/
