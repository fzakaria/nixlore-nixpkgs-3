From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 20kly: init at 1.4
Date: Wed, 15 Aug 2018 10:57:00 +0000
Message-ID: <45056.rc210234265@nixpkgs.nixlore.dev>
In-Reply-To: <45056.patch.de5c9863673b@nixpkgs.nixlore.dev>
References: <45056@nixpkgs.nixlore.dev> <45056.patch.de5c9863673b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45056#discussion_r210234265
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/20kly/default.nix b/pkgs/games/20kly/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  propagatedBuildInputs = with python2Packages; [ python pygame ];
> +
> +  buildPhase = "python -O -m compileall .";
> +
> +  installPhase = ''
> +    mkdir -p $out/share

Please quote shell variables.
