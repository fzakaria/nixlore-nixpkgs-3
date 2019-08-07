From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: init at 1.0.M1c alpha
Date: Wed, 07 Aug 2019 20:25:35 +0000
Message-ID: <66249.rc311747500@nixpkgs.nixlore.dev>
In-Reply-To: <66249.rc311720855@nixpkgs.nixlore.dev>
References: <66249@nixpkgs.nixlore.dev> <66249.rc311720855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66249#discussion_r311747500
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  phases = "installPhase";
> +
> +  # There must be a simpler "just unpack and copy, dammit" standard derivation.
> +  installPhase = ''
> +    mkdir -p ${placeholder "out"}/bin
> +
> +    ${gnutar}/bin/tar -zxf $src -C ${placeholder "out"}/bin

> Whatever got unpacked should be in the $CWD for you to copy into $out

I don't follow.  Please explain?
