From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zoneminder: Fix package and service build
Date: Thu, 27 Jun 2019 06:55:58 +0000
Message-ID: <63824.rc298031071@nixpkgs.nixlore.dev>
In-Reply-To: <63824.rc297953285@nixpkgs.nixlore.dev>
References: <63824@nixpkgs.nixlore.dev> <63824.rc297953285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63824#discussion_r298031071
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zoneminder/default.nix b/pkgs/servers/zoneminder/default.nix
> @@ -182,6 +182,9 @@ in stdenv.mkDerivation rec {
>      ln -s $out/share/zoneminder/www $out/share/zoneminder/www/zm
>    '';
>  
> +  # libdl.so.2: error adding symbols: DSO missing from command line
> +  LDFLAGS = "-ldl";

I don't know. Maybe it's the order of the linking flags. That's part of my output:
```
[100%] Linking CXX executable zma                                                                                                                                                                                                              
/nix/store/qw8rhqk004qmqgnkvkpj85l1s194ang1-binutils-2.31.1/bin/ld: /nix/store/xm8fav5cy5kmjqzqj1l7yqhnikj4i6ff-mariadb-10.3.15-dev/lib/libmysqlclient.a(ma_client_plugin.c.o): undefined reference to symbol 'dlclose@@GLIBC_2.2.5'           
/nix/store/qw8rhqk004qmqgnkvkpj85l1s194ang1-binutils-2.31.1/bin/ld: /nix/store/avr2x43njlq4kyb1a9zgrh6fih5fq4si-glibc-2.27/lib/libdl.so.2: error adding symbols: DSO missing from command line                                                 
collect2: error: ld returned 1 exit status                                                                                                                                                                                                     
make[2]: *** [src/CMakeFiles/zma.dir/build.make:101: src/zma] Error 1                                                                                                                                                                          
make[1]: *** [CMakeFiles/Makefile2:269: src/CMakeFiles/zma.dir/all] Error 2
```

I hope I fixed it in the correct way, I don't know.
