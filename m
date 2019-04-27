From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spotifyd: init at 0.2.4
Date: Sat, 27 Apr 2019 14:01:13 +0000
Message-ID: <55923.rc279156230@nixpkgs.nixlore.dev>
In-Reply-To: <55923.rc257502936@nixpkgs.nixlore.dev>
References: <55923@nixpkgs.nixlore.dev> <55923.rc257502936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55923#discussion_r279156230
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

right - saw too much python in Februrary :-D
