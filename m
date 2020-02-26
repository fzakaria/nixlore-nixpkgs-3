From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Lumpy, sambamba, and samblaster
Date: Wed, 26 Feb 2020 08:45:41 +0000
Message-ID: <75843.rc384343565@nixpkgs.nixlore.dev>
In-Reply-To: <75843.rc383678655@nixpkgs.nixlore.dev>
References: <75843@nixpkgs.nixlore.dev> <75843.rc383678655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75843#discussion_r384343565
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/lumpy/default.nix b/pkgs/applications/science/biology/lumpy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  nativeBuildInputs = [ which ];
> +  buildInputs =
> +    [ htslib zlib curl openssl python samblaster sambamba samtools hexdump ];
> +
> +  preConfigure = ''
> +    patchShebangs ./.
> +    sed -i 's/lumpy_filter: htslib/lumpy_filter:/' Makefile
> +    sed -i 's|../../lib/htslib/libhts.a|-lhts|' src/filter/Makefile

Done.
