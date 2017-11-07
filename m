From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] ns-3: init at 28.0
Date: Tue, 07 Nov 2017 13:08:00 +0000
Message-ID: <31346.rc149361437@nixpkgs.nixlore.dev>
In-Reply-To: <31346.rc149330659@nixpkgs.nixlore.dev>
References: <31346@nixpkgs.nixlore.dev> <31346.rc149330659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31346#discussion_r149361437
X-GitHub-Login: Mic92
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

If it increases speed significantly, then I would enable it.
