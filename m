From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opendune: init at 0.9
Date: Mon, 04 Jun 2018 10:06:35 +0000
Message-ID: <41415.rc192688766@nixpkgs.nixlore.dev>
In-Reply-To: <41415.patch.7cf5a17ee912@nixpkgs.nixlore.dev>
References: <41415@nixpkgs.nixlore.dev> <41415.patch.7cf5a17ee912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41415#discussion_r192688766
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/opendune/default.nix b/pkgs/games/opendune/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildInputs = [ SDL SDL_image SDL_mixer ];
> +
> +  installPhase = ''
> +    install -m 555 -D bin/opendune $out/bin/opendune
> +    echo 'set the opendune configuration at ~/.config/opendune/opendune.ini:'
> +    echo '[opendune]'
> +    echo 'datadir=/path/to/opendune-data'
> +    echo 'download dune2 into [datadir] http://www.bestoldgames.net/eng/old-games/dune-2.php'

Since this program will build by hydra, people will not see this message.
Therefore, it can become a comment in the header as well.
