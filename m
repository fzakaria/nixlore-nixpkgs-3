From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.2.2 -> 1.3.0
Date: Sat, 21 Dec 2019 00:50:47 +0000
Message-ID: <76112.rc360617202@nixpkgs.nixlore.dev>
In-Reply-To: <76112.rc360609412@nixpkgs.nixlore.dev>
References: <76112@nixpkgs.nixlore.dev> <76112.rc360609412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76112#discussion_r360617202
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -96,6 +92,8 @@ stdenv.mkDerivation rec {
>      substituteInPlace libhb/module.defs \
>        --replace '$(CONTRIB.build/)include/libxml2' ${libxml2.dev}/include/libxml2
>  
> +    substituteInPlace gtk/configure.ac --replace 'HB_LIBS="-lhandbrake -lavformat -lavfilter -lavcodec -lavutil -ldav1d -lswresample -lpostproc -ldvdnav -ldvdread -lmp3lame -lvorbis -lvorbisenc -logg -lx264 -lswscale -ltheoraenc -ltheoradec -lvpx -lz -lbz2 -lbluray -lass -lfontconfig -lfreetype -lxml2 -ljansson -lopus -lspeex -llzma"' 'HB_LIBS="-lhandbrake -lavformat -lavfilter -lavcodec -lavutil -ldav1d -lswresample -lpostproc -ldvdnav -ldvdread -lmp3lame -lvorbis -lvorbisenc -logg -lx264 -lswscale -ltheoraenc -ltheoradec -lvpx -lz -lbz2 -lbluray -lass -lfontconfig -lfreetype -lxml2 -ljansson -lopus -lspeex -llzma -ldl"'

I'm happy to do something else. I didn't add to `NIX_LDFLAGS` because it's one specific part of the build that's not working for us: the GTk-using `ghb` executable. The library is mentioned for that build [here](https://github.com/HandBrake/HandBrake/blob/master/gtk/configure.ac#L256), but I'm not sure how our build is not working as expected, so I opted for something to minimize the patching. In that respect, I'd prefer `NIX_LDFLAGS`, too.
