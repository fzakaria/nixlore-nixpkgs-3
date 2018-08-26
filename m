From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endgame-singularity: init at 0.30c
Date: Sun, 26 Aug 2018 16:37:42 +0000
Message-ID: <45057.rc212831953@nixpkgs.nixlore.dev>
In-Reply-To: <45057.patch.46fcc119e44a@nixpkgs.nixlore.dev>
References: <45057@nixpkgs.nixlore.dev> <45057.patch.46fcc119e44a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45057#discussion_r212831953
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/endgame-singularity/default.nix b/pkgs/games/endgame-singularity/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  nativeBuildInputs = [ unzip ]; # The music is zipped
> +  propagatedBuildInputs = with python2.pkgs; [ pygame numpy ];
> +
> +  # This is not an error: it needs both compilation rounds
> +  buildPhase = ''
> +    python -m compileall "singularity-${version}"
> +    python -O -m compileall "singularity-${version}"

`python2.interpreter`
