From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotifyd: init at 0.2.4
Date: Sun, 17 Feb 2019 13:00:09 +0000
Message-ID: <55923.rc257502936@nixpkgs.nixlore.dev>
In-Reply-To: <55923.patch.9f91b64c0ee6@nixpkgs.nixlore.dev>
References: <55923@nixpkgs.nixlore.dev> <55923.patch.9f91b64c0ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55923#discussion_r257502936
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19414,6 +19414,12 @@ in
>      };
>    };
>  
> +  spotifyd = callPackage ../applications/audio/spotifyd {
> +    withALSA = stdenv.isLinux;
> +    withPulseAudio = config.pulseaudio or true;

this would always evaluate to true.

Does it make sense to build it with both alsa and pulseaudio support on linux, and portaudio on darwin by default (and move that logic into `spotifyd/default.nix`)?
