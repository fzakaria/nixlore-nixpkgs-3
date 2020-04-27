From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: fixing pulseaudio access
Date: Mon, 27 Apr 2020 08:42:00 +0000
Message-ID: <85451.rc415624081@nixpkgs.nixlore.dev>
In-Reply-To: <85451.rc415623508@nixpkgs.nixlore.dev>
References: <85451@nixpkgs.nixlore.dev> <85451.rc415623508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85451#discussion_r415624081
X-GitHub-Login: Mic92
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

https://github.com/NixOS/nixpkgs/blob/f3282c8d1e0ce6ba5d9f6aeddcfad51d879c7a4a/pkgs/applications/audio/bitwig-studio/bitwig-studio2.nix#L13
