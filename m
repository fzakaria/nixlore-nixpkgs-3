From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.2.2 -> 1.3.0
Date: Fri, 20 Dec 2019 23:43:34 +0000
Message-ID: <76112.rc360609412@nixpkgs.nixlore.dev>
In-Reply-To: <76112.patch.7978601e8dfe@nixpkgs.nixlore.dev>
References: <76112@nixpkgs.nixlore.dev> <76112.patch.7978601e8dfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76112#discussion_r360609412
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -96,6 +92,8 @@ stdenv.mkDerivation rec {
>      substituteInPlace libhb/module.defs \
>        --replace '$(CONTRIB.build/)include/libxml2' ${libxml2.dev}/include/libxml2
>  
> +    substituteInPlace gtk/configure.ac --replace 'HB_LIBS="-lhandbrake -lavformat -lavfilter -lavcodec -lavutil -ldav1d -lswresample -lpostproc -ldvdnav -ldvdread -lmp3lame -lvorbis -lvorbisenc -logg -lx264 -lswscale -ltheoraenc -ltheoradec -lvpx -lz -lbz2 -lbluray -lass -lfontconfig -lfreetype -lxml2 -ljansson -lopus -lspeex -llzma"' 'HB_LIBS="-lhandbrake -lavformat -lavfilter -lavcodec -lavutil -ldav1d -lswresample -lpostproc -ldvdnav -ldvdread -lmp3lame -lvorbis -lvorbisenc -logg -lx264 -lswscale -ltheoraenc -ltheoradec -lvpx -lz -lbz2 -lbluray -lass -lfontconfig -lfreetype -lxml2 -ljansson -lopus -lspeex -llzma -ldl"'

Would not something like `NIX_LDFLAGS = "-ldl";` be more clear? Also could you add a comment linking to an upstream issue? It [uses](https://github.com/HandBrake/HandBrake/blob/20fe4b6ebd371b96af85090b3a23c7a14b405bdf/libhb/ports.c#L1394) `dlopen`, so it should link against libdl.
