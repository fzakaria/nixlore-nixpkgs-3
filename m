From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] octave: Use qt5 and other improvements
Date: Tue, 18 Feb 2020 16:30:52 +0000
Message-ID: <79864.rc380788160@nixpkgs.nixlore.dev>
In-Reply-To: <79864.patch.3fa64cd5de6a@nixpkgs.nixlore.dev>
References: <79864@nixpkgs.nixlore.dev> <79864.patch.3fa64cd5de6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79864#discussion_r380788160
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9210,24 +9210,66 @@ in
> [...]
> +  # - OpenMP SMP multithreading:            yes
> +  # - Truncate intermediate FP results:     yes
> +  # - Build cross tools:                    no
> +  # - Build docs:                           yes
> +  # Build summary for this flavor
> +  octaveFull = (lowPrio (libsForQt512.callPackage ../development/interpreters/octave {
> +    python = python3;
> +    sundials = sundials_2;

same as above.
