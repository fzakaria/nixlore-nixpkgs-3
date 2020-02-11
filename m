From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highfive: init at 2.2
Date: Tue, 11 Feb 2020 09:13:41 +0000
Message-ID: <78947.rc377512364@nixpkgs.nixlore.dev>
In-Reply-To: <78947.patch.473990efd77d@nixpkgs.nixlore.dev>
References: <78947@nixpkgs.nixlore.dev> <78947.patch.473990efd77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78947#discussion_r377512364
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/highfive/default.nix b/pkgs/development/libraries/highfive/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ]
> +  ++ (stdenv.lib.optionals mpiSupport [ "-DHIGHFIVE_PARALLEL_HDF5=ON" ]);
> +
> +  meta = with stdenv.lib; {
> +    inherit version;
> +    description = "Header-only C++ HDF5 interface";
> +    license = licenses.boost;
> +    homepage = https://bluebrain.github.io/HighFive/ ;

For historical reasons, URL notation is discouraged in nixpkgs. Use a string instead, if possible.
