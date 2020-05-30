From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex: init at unstable-2020-06-19
Date: Sat, 30 May 2020 07:57:15 +0000
Message-ID: <88821.rc432820825@nixpkgs.nixlore.dev>
In-Reply-To: <88821.rc432504244@nixpkgs.nixlore.dev>
References: <88821@nixpkgs.nixlore.dev> <88821.rc432504244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88821#discussion_r432820825
X-GitHub-Login: TheBrainScrambler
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

I know they did in the AUR. The thing is, it only adds an option in the config to enable it, but doesn't enforce it if it is disabled, so I thought it was ok.
Also something else, I noticed that a sm64pc.config file spawned in my working directory by launching the game. It would be nice to handle its config later in some NixOS module.
