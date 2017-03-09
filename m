From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: fix Perl shebangs
Date: Thu, 09 Mar 2017 06:57:59 +0000
Message-ID: <23631.rc105097359@nixpkgs.nixlore.dev>
In-Reply-To: <23631.patch.2c02c84cdcee@nixpkgs.nixlore.dev>
References: <23631@nixpkgs.nixlore.dev> <23631.patch.2c02c84cdcee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23631#discussion_r105097359
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilator/default.nix b/pkgs/applications/science/electronics/verilator/default.nix
> @@ -12,6 +12,10 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>    buildInputs = [ perl flex_2_6_1 bison ];
>  
> +  postInstall = ''
> +    sed -i -e '3a\#!/usr/bin/env perl' -e '1,3d' $out/bin/{verilator,verilator_coverage,verilator_profcfunc}

would

``` 
 sed -i -e '3a\#!/${pkgs}/bin/perl' -e '1,3d' $out/bin/{verilator,verilator_coverage,verilator_profcfunc}
```

also work here?
