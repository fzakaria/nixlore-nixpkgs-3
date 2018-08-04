From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cplex: init at 12.8
Date: Sat, 04 Aug 2018 12:28:20 +0000
Message-ID: <44029.rc207707573@nixpkgs.nixlore.dev>
In-Reply-To: <44029.rc207568511@nixpkgs.nixlore.dev>
References: <44029@nixpkgs.nixlore.dev> <44029.rc207568511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44029#discussion_r207707573
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  nativeBuildInputs = [ coreutils makeWrapper ];
> +  buildInputs = [ openjdk gtk2 xorg.libXtst glibcLocales ];
> +
> +  phases = "patchPhase buildPhase installPhase fixupPhase";
> +
> +  patchPhase = ''
> +    sed -e 's|/usr/bin/tr"|tr"         |' $src > $name

With the cp in the unpackPhase, sed -i does the job. (BTW, I did not use the builtin substituteInPlace because it is way too slow on such a large file).
