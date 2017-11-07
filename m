From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] ns-3: init at 28.0
Date: Tue, 07 Nov 2017 11:22:25 +0000
Message-ID: <31346.rc149338807@nixpkgs.nixlore.dev>
In-Reply-To: <31346.rc149330659@nixpkgs.nixlore.dev>
References: <31346@nixpkgs.nixlore.dev> <31346.rc149330659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31346#discussion_r149338807
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/networking/ns3/default.nix b/pkgs/development/libraries/science/networking/ns3/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  buildInputs = lib.optionals generateBindings [ pkgs.castxml pygccxml ]
> +    ++ stdenv.lib.optional withDoc [ doxygen graphviz imagemagick python ]
> +    ++ stdenv.lib.optional withManual [ python.pkgs.sphinx dia tetex ghostscript
> +   texlive.combined.scheme-medium ];
> +
> +  propagatedBuildInputs = with python.pythonPackages; with pkgs; [ gcc6 python ]
> +    ++ stdenv.lib.optional withGsl [ gsl-bin libgsl2 libgsl ]

ns3 supports many optional libraries and configurations, i prefer to keep the build small rather than list all of them. I made an exception for this one because it's supposed to improve simulation speed but I wouldn't mind removing it altogether.
