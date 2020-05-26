From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Tue, 26 May 2020 19:37:03 +0000
Message-ID: <88950.rc430659807@nixpkgs.nixlore.dev>
In-Reply-To: <88950.rc430620484@nixpkgs.nixlore.dev>
References: <88950@nixpkgs.nixlore.dev> <88950.rc430620484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88950#discussion_r430659807
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -127,21 +143,22 @@ in stdenv.mkDerivation rec {
>    # be available. Since this is an unzipped tarball fetched from github we
>    # have to do that ourself.
>    postPatch = ''
> -    printf '#include "libs/ardour/ardour/revision.h"\nnamespace ARDOUR { const char* revision = \"${tag}-${builtins.substring 0 8 src.rev}\"; }\n' > libs/ardour/revision.cc
> +    printf '#include "libs/ardour/ardour/revision.h"\nnamespace ARDOUR { const char* revision = "6.0"; const char* date = "2020-05-23"; }\n' > libs/ardour/revision.cc
> +    sed 's|/usr/include/libintl.h|${glibc.dev}/include/libintl.h|' -i wscript
>      patchShebangs ./tools/
> +    sed "382 s/mingw/x86_64/" -i libs/ardour/wscript

A failed `sed` does not halt the build. I changed this to `sed "382 s/fdjsaklfjldska/x86_64/" -i libs/ardour/wscript` and it continued building just fine (at least, until it errored out due to what this is trying to fix).

`echo asdf | sed "s/fdsa/jkl;/" && echo $?` -> `asdf` and `0`.

But yes, tracking down why this is necessary is a better idea.
