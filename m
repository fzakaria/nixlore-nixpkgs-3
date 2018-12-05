From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leela-zero: init at 0.16
Date: Wed, 05 Dec 2018 11:53:07 +0000
Message-ID: <51562.rc239035526@nixpkgs.nixlore.dev>
In-Reply-To: <51562.patch.b47d83f793c3@nixpkgs.nixlore.dev>
References: <51562@nixpkgs.nixlore.dev> <51562.patch.b47d83f793c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51562#discussion_r239035526
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/leela-zero/default.nix b/pkgs/games/leela-zero/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "12v6ngyd51qw0v8cwpwxwrk6hczha5abr9zcwipy8sgfmvv11blm";
> +  };
> +
> +  buildInputs = [ boost eigen opencl-headers ocl-icd zlib openblas ];
> +
> +  enableParallelBuilding = true;
> +
> +  sourceRoot = "source/src";

The GitHub repo includes a CMakeLists.txt, which seems to know how to search dependencies and install the results.

I think it would be better to add `nativeBuildInputs = [ cmake ];` and drop `sourceRoot`, `CXXFLAGS`, and `installPhase`.
