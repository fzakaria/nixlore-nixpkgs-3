From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP:Refactor Idris packaging infrastructure
Date: Sat, 09 Dec 2017 12:47:46 +0000
Message-ID: <31327.rc155921882@nixpkgs.nixlore.dev>
In-Reply-To: <31327.rc149454926@nixpkgs.nixlore.dev>
References: <31327@nixpkgs.nixlore.dev> <31327.rc149454926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31327#discussion_r155921882
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris-modules/with-packages.nix b/pkgs/development/idris-modules/with-packages.nix
> @@ -1,46 +1,20 @@
> [...]
> -  unpackPhase = ''
> -    cat >idris.c <<EOF
> -    #include <stdlib.h>
> -    #include <unistd.h>
> -    #include <stdio.h>
> +  postBuild = ''
> +    wrapProgram $out/bin/idris \
> +      --set IDRIS_LIBRARY_PATH $out/libs

I don't think it is terrible to overwrite the `IDRIS_LIBRARY_PATH` for now, users can easily package their libraries and let nix manage them.
