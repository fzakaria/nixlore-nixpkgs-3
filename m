From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP:Refactor Idris packaging infrastructure
Date: Fri, 10 Nov 2017 00:14:18 +0000
Message-ID: <31327.rc150125083@nixpkgs.nixlore.dev>
In-Reply-To: <31327.rc149454926@nixpkgs.nixlore.dev>
References: <31327@nixpkgs.nixlore.dev> <31327.rc149454926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31327#discussion_r150125083
X-GitHub-Login: shlevy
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

Originally I just had it respect the original `IDRIS_LIBRARY_PATH` and not override it. The real solution is to let IDRIS_LIBRARY_PATH have multiple colon-separated entries though.
