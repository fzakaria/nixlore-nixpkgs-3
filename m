From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] update most packages I maintain
Date: Sun, 13 Jan 2019 14:27:24 +0000
Message-ID: <53818.rc247348864@nixpkgs.nixlore.dev>
In-Reply-To: <53818.rc247338233@nixpkgs.nixlore.dev>
References: <53818@nixpkgs.nixlore.dev> <53818.rc247338233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53818#discussion_r247348864
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/openmpt123/default.nix b/pkgs/applications/audio/openmpt123/default.nix
> @@ -1,24 +1,30 @@
> [...]
> -  ++ stdenv.lib.optional (stdenv.isDarwin) "SHARED_SONAME=0";
> -  installFlags = "PREFIX=\${out}";
> +
> +  enableParallelBuilding = true;
> +  doCheck = true;
> +
> +  buildInputs = [ pkgconfig ];
> +  nativeBuildInputs = [ zlib mpg123 libogg libvorbis portaudio libsndfile flac ];

@FRidh corrected, thanks!
