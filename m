From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endgame-singularity: init at 0.30c
Date: Wed, 15 Aug 2018 10:13:09 +0000
Message-ID: <45057.rc210225726@nixpkgs.nixlore.dev>
In-Reply-To: <45057.patch.46fcc119e44a@nixpkgs.nixlore.dev>
References: <45057@nixpkgs.nixlore.dev> <45057.patch.46fcc119e44a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45057#discussion_r210225726
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/endgame-singularity/default.nix b/pkgs/games/endgame-singularity/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  buildInputs = [ unzip ]; # The music is zipped
> +  propagatedBuildInputs = with python2Packages; [ python pygame numpy ];
> +
> +  # Add shebang to main file
> +  postPatch = ''
> +    echo '#!${python2Packages.python}/bin/python'\
> +         $'\n'$(cat singularity-${version}/singularity.py)\
> +         > singularity-${version}/singularity.py

Will this cause problems? Should I use `sponge`?
