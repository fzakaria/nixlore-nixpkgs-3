From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] update most packages I maintain
Date: Sun, 13 Jan 2019 08:41:25 +0000
Message-ID: <53818.rc247338233@nixpkgs.nixlore.dev>
In-Reply-To: <53818.patch.f2b9162167f4@nixpkgs.nixlore.dev>
References: <53818@nixpkgs.nixlore.dev> <53818.patch.f2b9162167f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53818#discussion_r247338233
X-GitHub-Login: FRidh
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

`buildInputs` and `nativeBuildInputs` are the other way around
