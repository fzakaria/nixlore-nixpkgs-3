From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highfive: init at 2.2
Date: Tue, 31 Mar 2020 18:51:56 +0000
Message-ID: <78947.rc401139325@nixpkgs.nixlore.dev>
In-Reply-To: <78947.patch.473990efd77d@nixpkgs.nixlore.dev>
References: <78947@nixpkgs.nixlore.dev> <78947.patch.473990efd77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78947#discussion_r401139325
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/highfive/default.nix b/pkgs/development/libraries/highfive/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv
> +, fetchFromGitHub
> +, cmake
> +, boost
> +, eigen
> +, hdf5

Another alternative which is commonly used
```suggestion
, hdf5
, mpiSupport ? hdf5.mpiSupport, mpi ? hdf5.mpi
```
