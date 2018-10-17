From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add licenses
Date: Wed, 17 Oct 2018 20:54:44 +0000
Message-ID: <48638.rc226090835@nixpkgs.nixlore.dev>
In-Reply-To: <48638.patch.ed09cdd0f6bd@nixpkgs.nixlore.dev>
References: <48638@nixpkgs.nixlore.dev> <48638.patch.ed09cdd0f6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48638#discussion_r226090835
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiodbc/default.nix b/pkgs/development/libraries/libiodbc/default.nix
> @@ -17,9 +17,10 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  meta = {
> +  meta = with stdenv.lib; {
>      description = "iODBC driver manager";
>      homepage = http://www.iodbc.org;
> -    platforms = stdenv.lib.platforms.unix;
> +    platforms = platforms.unix;
> +    license = licenses.bsd3;

```suggestion
    license = with licenses; [ bsd3 lgpl2 ];
```

> The iODBC driver manager is provided dual-licensed under the terms of both the Library GNU Public License Version 2, dated June 1991, or the New BSD license, at your choice.

[Source](http://www.iodbc.org/dataspace/doc/iodbc/wiki/iodbcWiki/License)
