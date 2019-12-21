From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.2.2 -> 1.3.0
Date: Sat, 21 Dec 2019 01:11:16 +0000
Message-ID: <76112.rc360618914@nixpkgs.nixlore.dev>
In-Reply-To: <76112.rc360609412@nixpkgs.nixlore.dev>
References: <76112@nixpkgs.nixlore.dev> <76112.rc360609412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76112#discussion_r360618914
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

That line is only a fallback branch. For us, it would have to be in the `*-*-linux*` branch. And apparently they fixed it sometime after the release:

https://github.com/HandBrake/HandBrake/commit/f7bc55eb2cf06759b2cbe339c858d1d6a6b2d831#diff-3bfc7b7ac6e2f746f2fa2173192d96fdR253
