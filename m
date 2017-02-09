From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-play-music-desktop-player: init at 4.2.0
Date: Thu, 09 Feb 2017 15:03:11 +0000
Message-ID: <22554.rc100324786@nixpkgs.nixlore.dev>
In-Reply-To: <22554.patch.62be972de9b3@nixpkgs.nixlore.dev>
References: <22554@nixpkgs.nixlore.dev> <22554.patch.62be972de9b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22554#discussion_r100324786
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/google-play-music-desktop-player/default.nix b/pkgs/applications/audio/google-play-music-desktop-player/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    # TODO: Replace 4.0.5 with ${version} on next version bump
> +    url = "https://github.com/MarshallOfSound/Google-Play-Music-Desktop-Player-UNOFFICIAL-/releases/download/v${version}/google-play-music-desktop-player_4.0.5_amd64.deb";
> +    sha256 = "11qqdhjbh60v9fvikkgnisqlad78670gq7rbm24160n06b0q7p4r";
> +  };
> +
> +  buildInputs = [ dpkg makeWrapper ];
> +
> +  phases = [ "unpackPhase" "installPhase" ];

It's better to use `dontBuild = true` instead because then the other phases will still get called.
