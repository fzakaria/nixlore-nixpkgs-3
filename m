From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cplex: init at 12.8
Date: Sat, 04 Aug 2018 12:26:27 +0000
Message-ID: <44029.rc207707523@nixpkgs.nixlore.dev>
In-Reply-To: <44029.rc207567613@nixpkgs.nixlore.dev>
References: <44029@nixpkgs.nixlore.dev> <44029.rc207567613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44029#discussion_r207707523
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      ''
> +    else
> +      releasePath;
> +
> +  nativeBuildInputs = [ coreutils makeWrapper ];
> +  buildInputs = [ openjdk gtk2 xorg.libXtst glibcLocales ];
> +
> +  phases = "patchPhase buildPhase installPhase fixupPhase";

cp $src $name
