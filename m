From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gbsplay: init at version 2016-12-17
Date: Thu, 26 Jan 2017 00:01:56 +0000
Message-ID: <22146.rc97908226@nixpkgs.nixlore.dev>
In-Reply-To: <22146.patch.c84c72063109@nixpkgs.nixlore.dev>
References: <22146@nixpkgs.nixlore.dev> <22146.patch.c84c72063109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22146#discussion_r97908226
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gbsplay/default.nix b/pkgs/applications/audio/gbsplay/default.nix
> @@ -11,26 +11,18 @@ stdenv.mkDerivation {
> [...]
> +     "--disable-nas" "--disable-dsound" "--disable-i18n" ];
>  
> +  makeFlagsArray = [ "tests=" ];
>  
>    meta = with stdenv.lib; {
>      description = "gameboy sound player";
>      license = licenses.gpl1;
> +    platforms = ["i686-linux" "x86_64-linux"];

`platforms = platforms.linux/unix;` should generally fit better.
