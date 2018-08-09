From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: enable working, fix fixable, disable broken tests
Date: Thu, 09 Aug 2018 17:47:59 +0000
Message-ID: <44825.rc209020636@nixpkgs.nixlore.dev>
In-Reply-To: <44825.patch.7b1d19097448@nixpkgs.nixlore.dev>
References: <44825@nixpkgs.nixlore.dev> <44825.patch.7b1d19097448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44825#discussion_r209020636
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdevil/default.nix b/pkgs/development/libraries/libdevil/default.nix
> @@ -42,6 +42,13 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  postPatch = ''
> +    for a in test/Makefile.in test/format_test/format_checks.sh.in ; do
> +      substituteInPlace $a \
> +        --replace /bin/bash ${bash}/bin/bash

I think it's considered more portable to do ```stdenv.shell``` instad of ```${bash}/bin/bash```.
