From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gprof2dot: 2015-04-27 -> 2017-09-19
Date: Sat, 26 Jan 2019 10:25:49 +0000
Message-ID: <54580.rc251195018@nixpkgs.nixlore.dev>
In-Reply-To: <54580.patch.a04e81898cf9@nixpkgs.nixlore.dev>
References: <54580@nixpkgs.nixlore.dev> <54580.patch.a04e81898cf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54580#discussion_r251195018
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3073,7 +3073,13 @@ in
> [...]
> -  gprof2dot = callPackage ../development/tools/profiling/gprof2dot { };
> +  gprof2dot_py2 = callPackage ../development/tools/profiling/gprof2dot {
> +    pythonPackages = python2Packages;
> +  };
> +
> +  gprof2dot_py3 = callPackage ../development/tools/profiling/gprof2dot {
> +    pythonPackages = python3Packages;
> +  };

@FRidh should we move it into pythonPackages instead case?
