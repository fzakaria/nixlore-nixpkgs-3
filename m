From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmpi: 1.10.7->3.0.0, add markuskowa as maintainer
Date: Thu, 25 Jan 2018 11:26:23 +0000
Message-ID: <34065.rc163816067@nixpkgs.nixlore.dev>
In-Reply-To: <34065.patch.58765282f821@nixpkgs.nixlore.dev>
References: <34065@nixpkgs.nixlore.dev> <34065.patch.58765282f821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34065#discussion_r163816067
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -10,41 +10,46 @@
> [...]
> +  doCheck = true;
> +
>    meta = {
>      homepage = http://www.open-mpi.org/;
>      description = "Open source MPI-2 implementation";
>      longDescription = "The Open MPI Project is an open source MPI-2 implementation that is developed and maintained by a consortium of academic, research, and industry partners. Open MPI is therefore able to combine the expertise, technologies, and resources from all across the High Performance Computing community in order to build the best MPI library available. Open MPI offers advantages for system and software vendors, application developers and computer science researchers.";
> -    maintainers = [ ];
> +    maintainers = with maintainers; [ markuskowa ];

It should be `with stdenv.lib.maintainers` I think.

This would be fine if in line 48 you had `meta = with stdenv.lib; {` (which is often done since `stdenv.lib` is used to access `licenses` and `maintainers`). Since no license is given here (maybe there should), you can just fix the `with` in line 52.
