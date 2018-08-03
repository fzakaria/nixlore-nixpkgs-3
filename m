From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cplex: init at 12.8
Date: Fri, 03 Aug 2018 14:46:08 +0000
Message-ID: <44029.rc207568511@nixpkgs.nixlore.dev>
In-Reply-To: <44029.patch.7aa1e37b2e64@nixpkgs.nixlore.dev>
References: <44029@nixpkgs.nixlore.dev> <44029.patch.7aa1e37b2e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44029#discussion_r207568511
X-GitHub-Login: infinisil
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

Use `sed -i` to modify the file inplace, no need to `> $name`
