From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parmetis: init at 4.0.3
Date: Thu, 13 Sep 2018 18:05:18 +0000
Message-ID: <46615.rc217481369@nixpkgs.nixlore.dev>
In-Reply-To: <46615.patch.4ef442a14a71@nixpkgs.nixlore.dev>
References: <46615@nixpkgs.nixlore.dev> <46615.patch.4ef442a14a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46615#discussion_r217481369
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/parmetis/default.nix b/pkgs/development/libraries/science/math/parmetis/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "ParMETIS is an MPI-based parallel library that implements a variety of algorithms for partitioning unstructured graphs, meshes, and for computing fill-reducing orderings of sparse matrices";
> +    homepage = http://glaros.dtc.umn.edu/gkhome/metis/parmetis/overview;
> +    platforms = stdenv.lib.platforms.all;
> +    license = licenses.cc-by-nc-sa-20;
> +    maintainers = [ maintainers.costrouc ];

please add `meta.platforms`.
