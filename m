From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] update most packages I maintain
Date: Sun, 13 Jan 2019 14:29:49 +0000
Message-ID: <53818.rc247348966@nixpkgs.nixlore.dev>
In-Reply-To: <53818.patch.f2b9162167f4@nixpkgs.nixlore.dev>
References: <53818@nixpkgs.nixlore.dev> <53818.patch.f2b9162167f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53818#discussion_r247348966
X-GitHub-Login: FRidh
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

Note we often adjust this flag using `usePulseAudio = config.pulseaudio or stdenv.isLinux;`
