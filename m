From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] update most packages I maintain
Date: Sun, 13 Jan 2019 14:55:59 +0000
Message-ID: <53818.rc247349849@nixpkgs.nixlore.dev>
In-Reply-To: <53818.rc247348966@nixpkgs.nixlore.dev>
References: <53818@nixpkgs.nixlore.dev> <53818.rc247348966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53818#discussion_r247349849
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/openmpt123/default.nix b/pkgs/applications/audio/openmpt123/default.nix
> @@ -1,24 +1,30 @@
> [...]
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ SDL2 flac libsndfile ];
> -  makeFlags = [ "NO_PULSEAUDIO=1 NO_LTDL=1 TEST=0 EXAMPLES=0" ]
> -  ++ stdenv.lib.optional (stdenv.isDarwin) "SHARED_SONAME=0";
> -  installFlags = "PREFIX=\${out}";
> +  buildInputs = [ zlib mpg123 libogg libvorbis portaudio libsndfile flac ];
> +
> +  configureFlags = [

@FRidh Done, thanks!
