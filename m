From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmvg: init at v1.1
Date: Fri, 05 May 2017 12:57:35 +0000
Message-ID: <25480.rc114989680@nixpkgs.nixlore.dev>
In-Reply-To: <25480.rc114988542@nixpkgs.nixlore.dev>
References: <25480@nixpkgs.nixlore.dev> <25480.rc114988542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25480#discussion_r114989680
X-GitHub-Login: mdaiter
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

Not sure. Haven't tried it, although I generally prefer to be as atomic as possible and assume as little as possible about the current build system at hand. Will the compile break if `glibc` (or another appropriate POSIX-provider) is not passed in? As in, will NixOS inherently include this if `stdenv` is already included?
