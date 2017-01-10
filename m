From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR19: 19.1.6 -> 19.2
Date: Tue, 10 Jan 2017 22:27:27 +0000
Message-ID: <21775.rc95472259@nixpkgs.nixlore.dev>
In-Reply-To: <21775.rc95353320@nixpkgs.nixlore.dev>
References: <21775@nixpkgs.nixlore.dev> <21775.rc95353320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21775#discussion_r95472259
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/R19.nix b/pkgs/development/interpreters/erlang/R19.nix
> @@ -45,6 +45,8 @@ stdenv.mkDerivation rec {
>  
>    preConfigure = ''
>      ./otp_build autoconf
> +  '' + optionalString stdenv.isDarwin ''
> +    substituteInPlace configure --replace "sw_vers" "/usr/bin/sw_vers"

  @mdaiter, here's the *what*. I'm still not sure about the *why*.```fish
  git diff tags/OTP-19.1.6 tags/OTP-19.2 -- configure.in
  ```
  ```diff
  diff --git a/configure.in b/configure.in
  index 8dd4e588d..a149acbb5 100644
  --- a/configure.in
  +++ b/configure.in
  @@ -105,7 +105,6 @@ else
   fi
   AC_SUBST(CROSS_COMPILING)
   
  -
   AC_ARG_ENABLE(bootstrap-only,
   AS_HELP_STRING([--enable-bootstrap-only],
                  [enable bootstrap only configuration]),
  @@ -371,6 +370,49 @@ if test X${enable_native_libs} = Xyes -a X${enable_hipe} != Xno; then
   fi
   AC_SUBST(NATIVE_LIBS_ENABLED)
   
  +if test $CROSS_COMPILING = no; then
  +   case $host_os in
  +   	darwin*)
  +	   macosx_version=`sw_vers -productVersion`
  +	   test $? -eq 0 || {
  +	   	AC_MSG_ERROR([Failed to execute 'sw_vers'; please provide it in PATH])
  +	   }
  +	   [case "$macosx_version" in
  +	       [1-9][0-9].[0-9])
  +	          int_macosx_version=`echo $macosx_version | sed 's|\([^\.]*\)\.\([^\.]*\)|\1\2|'`;;
  +	       [1-9][0-9].[0-9].[0-9])
  +	          int_macosx_version=`echo $macosx_version | sed 's|\([^\.]*\)\.\([^\.]*\)\.\([^\.]*\)|\1\2\3|'`;;
  +	       [1-9][0-9].[1-9][0-9])
  +	          int_macosx_version=`echo $macosx_version | sed 's|\([^\.]*\)\.\([^\.]*\)|\1\200|'`;;
  +	       [1-9][0-9].[1-9][0-9].[0-9])
  +	          int_macosx_version=`echo $macosx_version | sed 's|\([^\.]*\)\.\([^\.]*\)\.\([^\.]*\)|\1\20\3|'`;;
  +	       [1-9][0-9].[1-9][0-9].[1-9][0-9])
  +	          int_macosx_version=`echo $macosx_version | sed 's|\([^\.]*\)\.\([^\.]*\)\.\([^\.]*\)|\1\2\3|'`;;
  +	       *)
  +		  int_macosx_version=unexpected;;
  +	   esac]
  +	   test $int_macosx_version != unexpected || {
  +	   	AC_MSG_ERROR([Unexpected MacOSX version ($macosx_version) returned by 'sw_vers -productVersion'; this configure script probably needs to be updated])
  +	   }
  +	   AC_TRY_COMPILE([
  +#if __ENVIRONMENT_MAC_OS_X_VERSION_MIN_REQUIRED__ > $int_macosx_version
  +#error Compiling for a newer MacOSX version...
  +#endif
  +		], [;],
  +		[],
  +		[AC_MSG_ERROR([
  +
  +  You are natively building Erlang/OTP for a later version of MacOSX
  +  than current version ($macosx_version). You either need to
  +  cross-build Erlang/OTP, or set the environment variable
  +  MACOSX_DEPLOYMENT_TARGET to $macosx_version (or a lower version).
  +
  +])])
  +	   ;;
  +	*)
  +	   ;;
  +   esac
  +fi
   
   rm -f $ERL_TOP/lib/SKIP-APPLICATIONS
   for app in `cd lib && ls -d *`; do
  
  ```
