From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambootracker: init at 0.4.3
Date: Sun, 15 Mar 2020 17:29:23 +0000
Message-ID: <81840.rc392694665@nixpkgs.nixlore.dev>
In-Reply-To: <81840.rc392682407@nixpkgs.nixlore.dev>
References: <81840@nixpkgs.nixlore.dev> <81840.rc392682407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81840#discussion_r392694665
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bambootracker/default.nix b/pkgs/applications/audio/bambootracker/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ++ opt alsaSupport  "DEFINES+=__LINUX_ALSA__"
> +  ++ opt pulseSupport "DEFINES+=__LINUX_PULSE__"
> +  ++ opt jackSupport  "DEFINES+=__UNIX_JACK__";
> +
> +  postInstall = ''
> +    install -Dm644 ../BambooTracker.desktop $out/share/applications/BambooTracker.desktop
> +    installManPage ../BambooTracker*.1
> +    cp -r ../demos $out/share/BambooTracker/

Whoops, that was my intention. Fixed.
