From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] selinux: 2.7 -> 2.8
Date: Thu, 25 Jul 2019 09:04:25 +0000
Message-ID: <56965.rc307189665@nixpkgs.nixlore.dev>
In-Reply-To: <56965.rc303225481@nixpkgs.nixlore.dev>
References: <56965@nixpkgs.nixlore.dev> <56965.rc303225481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56965#discussion_r307189665
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libsemanage/default.nix b/pkgs/os-specific/linux/libsemanage/default.nix
> @@ -6,24 +6,22 @@ with stdenv.lib;
> [...]
>  
>    nativeBuildInputs = [ bison flex pkgconfig ];
>    buildInputs = [ libsepol libselinux bzip2 audit ]
>      ++ optionals enablePython [ swig python ];
>  
>    preBuild = ''
> -    makeFlagsArray+=("PREFIX=$out")
> +    makeFlagsArray+=("PREFIX=/")

The build files where changed in 2.8 so that `makeFlagsArray+=("DESTDIR=$out")` below is (correctly) prepended to `PREFIX`, thus with `PREFIX=$out` you get the same path, twice.
