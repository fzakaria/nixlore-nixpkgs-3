From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpgme: Fix build with python on macOS
Date: Wed, 15 Apr 2020 11:42:37 +0000
Message-ID: <85287.rc408778570@nixpkgs.nixlore.dev>
In-Reply-To: <85287.rc408742204@nixpkgs.nixlore.dev>
References: <85287@nixpkgs.nixlore.dev> <85287.rc408742204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85287#discussion_r408778570
X-GitHub-Login: kirelagin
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

They accept patches by email, and, for some reason, it hasn’t appeared in https://lists.gnupg.org/pipermail/gnupg-devel/2020-April/ yet.
