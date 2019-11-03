From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smplayer: 19.5.0 -> 19.10.0
Date: Sun, 03 Nov 2019 14:35:56 +0000
Message-ID: <72660.rc341854547@nixpkgs.nixlore.dev>
In-Reply-To: <72660.rc341853645@nixpkgs.nixlore.dev>
References: <72660@nixpkgs.nixlore.dev> <72660.rc341853645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72660#discussion_r341854547
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/smplayer/default.nix b/pkgs/applications/video/smplayer/default.nix
> @@ -13,13 +14,12 @@ mkDerivation rec {
> [...]
> -  '';
> +  makeFlags = [ "PREFIX=${placeholder "out"}" ];
>  
>    meta = {
>      description = "A complete front-end for MPlayer";
> -    homepage = http://smplayer.sourceforge.net/;
> +    longDescription = "Either mplayer or mpv should also be installed for smplayer to play medias";
> +    homepage = "https://www.smplayer.info";

Ok.
I actually wanted to update the URL itself, the quotes part was not intentional. I'll correct it.
