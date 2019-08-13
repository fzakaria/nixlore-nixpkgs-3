From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-cpp: init at 0.11.0
Date: Tue, 13 Aug 2019 15:22:19 +0000
Message-ID: <66525.rc313460228@nixpkgs.nixlore.dev>
In-Reply-To: <66525.patch.ac6adc82609c@nixpkgs.nixlore.dev>
References: <66525@nixpkgs.nixlore.dev> <66525.patch.ac6adc82609c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66525#discussion_r313460228
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/crc32c/default.nix b/pkgs/development/libraries/crc32c/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    rev = version;
> +    sha256 = "1sazkis9rzbrklfrvk7jn1mqywnq4yghmzg94mxd153h8b1sb149";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ gflags ];
> +NIX_CFLAGS_COMPILE = stdenv.lib.optional stdenv.isAarch64 "-march=armv8-a+crc";

Could you fix the indenting there please?
