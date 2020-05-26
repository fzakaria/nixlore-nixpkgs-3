From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: add ardour 6 and make it the default
Date: Tue, 26 May 2020 18:28:33 +0000
Message-ID: <88950.rc430620484@nixpkgs.nixlore.dev>
In-Reply-To: <88950.patch.973b838178d4@nixpkgs.nixlore.dev>
References: <88950@nixpkgs.nixlore.dev> <88950.patch.973b838178d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88950#discussion_r430620484
X-GitHub-Login: magnetophon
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

This is a bit of a hack to get it to compile.
The point is to run: https://github.com/Ardour/ardour/blob/master/libs/ardour/wscript#L383
As discussed with ardour developer @x42 on IRC:

(15:12:50) rgareus: magnetophon: That's odd, I have only seen this with windows asm. The "-D" flag is not ignored but used for debug, message so all the defined -DHAVE_..  -> "H" is passed on.
(15:13:56) rgareus: magnetophon: the solution on GNU/Linux is to use a GNU asbm.   -> man 1 as  "-D  Ignored."
(15:15:32) rgareus: magnetophon: alternatively try https://github.com/Ardour/ardour/blob/master/libs/ardour/wscript#L383  (remove the condition to use it only for windows)


Open to suggestions!
