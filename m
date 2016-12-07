From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: init at 4.2.0
Date: Wed, 07 Dec 2016 16:01:15 +0000
Message-ID: <19898.rc91324010@nixpkgs.nixlore.dev>
In-Reply-To: <19898.rc88611823@nixpkgs.nixlore.dev>
References: <19898@nixpkgs.nixlore.dev> <19898.rc88611823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19898#discussion_r91324010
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

I think that I found the solution! I completely removed this part and simply added a boost override in the callPackages:

```
 inherit (callPackages ../tools/filesystems/irods rec {   
           stdenv = llvmPackages_38.libcxxStdenv;         
           libcxx = llvmPackages_38.libcxx;               
           boost = boost160.override { inherit stdenv; }; 
         })                                               
     irods                                                
     irods-icommands;                                     
```

I re-tested my binaries. It works!
