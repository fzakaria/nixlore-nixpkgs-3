From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gprof2dot: 2015-04-27 -> 2017-09-19
Date: Tue, 29 Jan 2019 20:56:11 +0000
Message-ID: <54580.rc252013556@nixpkgs.nixlore.dev>
In-Reply-To: <54580.rc251195018@nixpkgs.nixlore.dev>
References: <54580@nixpkgs.nixlore.dev> <54580.rc251195018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54580#discussion_r252013556
X-GitHub-Login: FRidh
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

If the output is generated in a Python env, and the output depends on the Python version of the env, then yes, I think we should.
