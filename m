From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-play-music-desktop-player: init at 4.2.0
Date: Thu, 09 Feb 2017 15:04:59 +0000
Message-ID: <22554.rc100325345@nixpkgs.nixlore.dev>
In-Reply-To: <22554.patch.62be972de9b3@nixpkgs.nixlore.dev>
References: <22554@nixpkgs.nixlore.dev> <22554.patch.62be972de9b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22554#discussion_r100325345
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/google-play-music-desktop-player/default.nix b/pkgs/applications/audio/google-play-music-desktop-player/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out
> +    cp -r ./usr/share $out
> +    cp -r ./usr/bin $out
> +
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +             "$out/share/google-play-music-desktop-player/Google Play Music Desktop Player"

This step and fixing the rpath for the deps should be automatically taken care of by the fixupPhase (see dontBuild comment) if you add all packages to buildInputs.
