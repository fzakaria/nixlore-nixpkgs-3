From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: update, hoomd-blue, dl_poly: init
Date: Fri, 14 Sep 2018 20:35:31 +0000
Message-ID: <46667.rc217835166@nixpkgs.nixlore.dev>
In-Reply-To: <46667@nixpkgs.nixlore.dev>
References: <46667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46667#discussion_r217835166
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/molecular-dynamics/hoomd-blue/default.nix b/pkgs/applications/science/molecular-dynamics/hoomd-blue/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    sha256 = "0in49f1dvah33nl5n2qqbssfynb31pw1ds07j8ziryk9w252j1al";
> +  };
> +
> +  passthru = {
> +    inherit components mpi;
> +  };
> +
> +  buildInputs = [ cmake stdenv pkgconfig ]

`pkgconfig` and `cmake` should be in `nativeBuildInputs`. No need to put `stdenv` to build inputs.
 The line should then read `nativeBuildInputs = [ cmake pkgconfig ];`
mpi goes into `buildInputs`.
