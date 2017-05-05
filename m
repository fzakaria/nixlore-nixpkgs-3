From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvg: init at v1.1
Date: Fri, 05 May 2017 13:05:02 +0000
Message-ID: <25480.rc114990952@nixpkgs.nixlore.dev>
In-Reply-To: <25480.rc114988542@nixpkgs.nixlore.dev>
References: <25480@nixpkgs.nixlore.dev> <25480.rc114988542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25480#discussion_r114990952
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmvg/default.nix b/pkgs/applications/science/misc/openmvg/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    # Tag v1.1
> +    rev = "f5ecb48";
> +    sha256 = "1di9i7yxnkdvl8lhflynmqw62gaxwv00r1sd7nzzs9qn63g0af0f";
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs =
> +       [ glibc ]

Providing a libc is the job of `stdenv`; explicit passing of `glibc` is likely to make porting the package to `darwin` (macOS) platform harder (unless just removing `glibc` is enough, of course…).
