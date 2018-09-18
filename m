From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Tue, 18 Sep 2018 16:55:12 +0000
Message-ID: <46667.rc218512438@nixpkgs.nixlore.dev>
In-Reply-To: <46667.r156467088@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev> <46667.r156467088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#discussion_r218512438
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/hoomd-blue/default.nix b/pkgs/applications/science/molecular-dynamics/hoomd-blue/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  };
> +
> +  passthru = {
> +    inherit components mpi;
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  buildInputs = stdenv.lib.optionals (mpi != null) [ mpi ];

Use a parameter, such as `withMpi`.
