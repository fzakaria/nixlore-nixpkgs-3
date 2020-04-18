From: "timsears" <timsears@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioconductor packages: 3.8 -> 3.10
Date: Sat, 18 Apr 2020 19:34:55 +0000
Message-ID: <82979.rc410741209@nixpkgs.nixlore.dev>
In-Reply-To: <82979.rc407187259@nixpkgs.nixlore.dev>
References: <82979@nixpkgs.nixlore.dev> <82979.rc407187259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82979#discussion_r410741209
X-GitHub-Login: timsears
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bwidget/default.nix b/pkgs/development/libraries/bwidget/default.nix
> @@ -6,7 +6,8 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/tcllib/bwidget-${version}.tar.gz";
> -    sha256 = "0knlnpmwam74v0qa1h9gg4f32vzzz7ays2wbslflf51ilg7nw6jk";
> +    #sha256 = "0knlnpmwam74v0qa1h9gg4f32vzzz7ays2wbslflf51ilg7nw6jk";

Thanks. No. I will get rid of it in an updated PR shortly. Just to note, updating the hash had no effect on the R packages that depend on bwdigets, They are all still broken. The updated PR will mark them all as broken.
