From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwsafe: 1.08.2 -> 1.09.0
Date: Wed, 18 Mar 2020 13:26:19 +0000
Message-ID: <81823.rc394343446@nixpkgs.nixlore.dev>
In-Reply-To: <81823.patch.0b2047d71299@nixpkgs.nixlore.dev>
References: <81823@nixpkgs.nixlore.dev> <81823.patch.0b2047d71299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81823#discussion_r394343446
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pwsafe/default.nix b/pkgs/applications/misc/pwsafe/default.nix
> @@ -1,27 +1,28 @@
> [...]
>      cmake gettext perl pkgconfig zip
>    ];
>    buildInputs = [
> -    libXext libXi libXt libXtst wxGTK31
> +    libXext libXi libXt libXtst wxGTK30
>      curl qrencode libuuid openssl xercesc
>      libyubikey yubikey-personalization
> +    file

This likely belongs to `nativeBuildInputs` if it is needed only at build time.
