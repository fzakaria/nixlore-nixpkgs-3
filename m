From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highfive: init at 2.2
Date: Tue, 31 Mar 2020 03:16:07 +0000
Message-ID: <78947.rc400618420@nixpkgs.nixlore.dev>
In-Reply-To: <78947.patch.473990efd77d@nixpkgs.nixlore.dev>
References: <78947@nixpkgs.nixlore.dev> <78947.patch.473990efd77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78947#discussion_r400618420
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/highfive/default.nix b/pkgs/development/libraries/highfive/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +let
> +  version = "2.2";
> +  mpiSupport = hdf5.mpiSupport;
> +  mpi = hdf5.mpi;
> +in
> +stdenv.mkDerivation {
> +  pname = "highfive";
> +  inherit version;

```suggestion
let

  mpiSupport = hdf5.mpiSupport;
  mpi = hdf5.mpi;
in
stdenv.mkDerivation rec {
  pname = "highfive";
  version = "2.2";
```
