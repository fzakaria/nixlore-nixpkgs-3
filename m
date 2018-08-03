From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cplex: init at 12.8
Date: Fri, 03 Aug 2018 16:54:59 +0000
Message-ID: <44029.rc207606189@nixpkgs.nixlore.dev>
In-Reply-To: <44029.rc207568511@nixpkgs.nixlore.dev>
References: <44029@nixpkgs.nixlore.dev> <44029.rc207568511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44029#discussion_r207606189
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

But $src is the original file, I don't want to modify that one. (The other option would be to first copy the file in the unpack phase...)
