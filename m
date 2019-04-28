From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carla: init at 2.0.0
Date: Sun, 28 Apr 2019 16:36:13 +0000
Message-ID: <60346.rc279202081@nixpkgs.nixlore.dev>
In-Reply-To: <60346.patch.79b1a95200c9@nixpkgs.nixlore.dev>
References: <60346@nixpkgs.nixlore.dev> <60346.patch.79b1a95200c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60346#discussion_r279202081
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    file liblo alsaLib fluidsynth ffmpeg jack2 libpulseaudio libsndfile
> +  ] ++ pythonPath
> +    ++ optional withQt qtbase
> +    ++ optional withGtk2 gtk2
> +    ++ optional withGtk3 gtk3;
> +
> +  installPhase = ''
> +    make PREFIX=$out install

```
installFlags = [ "PREFIX=$(out)" ];
```
