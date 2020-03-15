From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambootracker: init at 0.4.3
Date: Sun, 15 Mar 2020 15:05:37 +0000
Message-ID: <81840.rc392682407@nixpkgs.nixlore.dev>
In-Reply-To: <81840.patch.0e9f38426a24@nixpkgs.nixlore.dev>
References: <81840@nixpkgs.nixlore.dev> <81840.patch.0e9f38426a24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81840#discussion_r392682407
X-GitHub-Login: fgaz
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

imo keeping the `demos` subdirectory (`cp -r ../demos $out/share/BambooTracker/demos`) would be a bit nicer than having its contents copied directly in `share/BamboTracker`, but this is fine too
