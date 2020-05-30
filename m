From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex: init at unstable-2020-06-19
Date: Sat, 30 May 2020 08:28:26 +0000
Message-ID: <88821.rc432822694@nixpkgs.nixlore.dev>
In-Reply-To: <88821.rc432504244@nixpkgs.nixlore.dev>
References: <88821@nixpkgs.nixlore.dev> <88821.rc432504244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88821#discussion_r432822694
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sm64pc/default.nix b/pkgs/games/sm64pc/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ python3 pkg-config ];
> +  buildInputs = [ audiofile SDL2 hexdump ];
> +
> +  inherit baseRom;
> +
> +  makeFlags = [ "VERSION=${region}" ] ++ compileFlags;

> I know they did in the AUR. The thing is, it only adds an option in the config to enable it, but doesn't enforce it if it is disabled, so I thought it was ok.

Your suggestion just enables it though, and for subjective patches i don't think that's a good idea. There's already an option to enable it, with the `compileFlags` attribute. Though i guess that should be documented better, I'll add it to the `longDescription`.

> Also something else, I noticed that a sm64pc.config file spawned in my working directory by launching the game. It would be nice to handle its config later in some NixOS module.

Good idea! Though im currently not familiar enough with NixOS modules to do that :sweat_smile:
