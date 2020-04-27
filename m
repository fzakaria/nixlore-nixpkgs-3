From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: fixing pulseaudio access
Date: Mon, 27 Apr 2020 08:58:10 +0000
Message-ID: <85451.rc415635546@nixpkgs.nixlore.dev>
In-Reply-To: <85451.rc415623508@nixpkgs.nixlore.dev>
References: <85451@nixpkgs.nixlore.dev> <85451.rc415623508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85451#discussion_r415635546
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
> @@ -52,6 +52,23 @@ stdenv.mkDerivation rec {
>      ln -s $out/opt/teams/teams $out/bin/
>    '';
>  
> +  dontAutoPatchelf = true;
> +
> +  # Include runtimeDependencies in the RPATH of the included Node modules

@Mic92 It was made this way before, and the call module was falling back on ALSA.
