From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-cpp: init at 0.11.0
Date: Mon, 12 Aug 2019 18:17:18 +0000
Message-ID: <66525.rc313060311@nixpkgs.nixlore.dev>
In-Reply-To: <66525.patch.ac6adc82609c@nixpkgs.nixlore.dev>
References: <66525@nixpkgs.nixlore.dev> <66525.patch.ac6adc82609c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66525#discussion_r313060311
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/crc32c/default.nix b/pkgs/development/libraries/crc32c/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = version;
> +    sha256 = "1sazkis9rzbrklfrvk7jn1mqywnq4yghmzg94mxd153h8b1sb149";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ gflags ];
> +

```suggestion
NIX_CFLAGS_COMPILE = stdenv.lib.optional stdenv.isAarch64 "-march=armv8-a+crc";

```
I just saw that the build fails on aarch64-linux and recognized the error from #65504.
Building this without crc extensions fails on arm. 
Setting the target architecture as above should fix that issue and maybe the platforms can even be restricted a bit more.
Otherwise this looks fine to me :+1:.
