From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: init at 4.2.0
Date: Wed, 23 Nov 2016 08:14:48 +0000
Message-ID: <19898.rc89269705@nixpkgs.nixlore.dev>
In-Reply-To: <19898.rc88611823@nixpkgs.nixlore.dev>
References: <19898@nixpkgs.nixlore.dev> <19898.rc88611823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19898#discussion_r89269705
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/irods/common.nix b/pkgs/tools/filesystems/irods/common.nix
> @@ -0,0 +1,74 @@
> +{ stdenv, bzip2, zlib, autoconf, automake, cmake, gnumake, help2man , texinfo, libtool , cppzmq , libarchive, avro-cpp, boost, jansson, zeromq, openssl, pam, libiodbc, kerberos, gcc, libcxx, cross, which }:
> +
> +# Common attributes of irods packages
> +
> +with stdenv;
> +
> +# Boost and avro-c++ have to be built with the same stdenv

@FRidh :
Boost depends on avro-cpp.
Irods depends on boost.
I have to build irods with llvm38 and libcxx, see the call:
```
inherit (callPackages ../tools/filesystems/irods {
          stdenv = llvmPackages_38.libcxxStdenv;  
          libcxx = llvmPackages_38.libcxx;        
          boost = boost160;                       
        })                                        
    irods                                         
    irods-icommands;                              
```
But for it to work, boost needs also to be built with llvm38 and libcxx, and avro-cpp too.
If you see a better way to do this, I would be very glad if you could help me doing this way...

I really need this package to be merged...

Thank you
