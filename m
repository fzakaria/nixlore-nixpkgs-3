From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simplescreenrecorder: 0.3.8 -> 0.3.9
Date: Sat, 06 Jan 2018 02:37:11 +0000
Message-ID: <33497.rc160015215@nixpkgs.nixlore.dev>
In-Reply-To: <33497.patch.96507b7b569b@nixpkgs.nixlore.dev>
References: <33497@nixpkgs.nixlore.dev> <33497.patch.96507b7b569b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33497#discussion_r160015215
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/simplescreenrecorder/default.nix b/pkgs/applications/video/simplescreenrecorder/default.nix
> @@ -24,8 +24,8 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [  
> +  nativeBuildInputs = [ pkgconfig cmake ];
> +  buildInputs = [
>      alsaLib ffmpeg libjack2 libX11 libXext libXfixes mesa
>      libpulseaudio qt4
>    ];

`enableParallelBuilding = true;` no longer needed, cmake builds in parallel by default.
