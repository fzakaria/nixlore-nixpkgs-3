From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: add libcxx to default LDFLAGS and CPPFLAGS on Darwin
Date: Tue, 06 Feb 2018 09:56:38 +0000
Message-ID: <34651.rc166238753@nixpkgs.nixlore.dev>
In-Reply-To: <34651.rc166223669@nixpkgs.nixlore.dev>
References: <34651@nixpkgs.nixlore.dev> <34651.rc166223669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34651#discussion_r166238753
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
> @@ -61,6 +61,12 @@ stdenv.mkDerivation rec {
>      echo >>etc/Renviron.in "TZDIR=${tzdata}/share/zoneinfo"
>    '';
>  
> +  postBuild = stdenv.lib.optionalString stdenv.isDarwin ''
> +    sed -i etc/Makeconf \

Yes R does. `./configure --help` says
``` 
CPPFLAGS    (Objective) C/C++ preprocessor flags, e.g. -I<include dir> if
              you have headers in a nonstandard directory <include dir>
LDFLAGS     linker flags, e.g. -L<lib dir> if you have libraries in a
              nonstandard directory <lib dir>
```
