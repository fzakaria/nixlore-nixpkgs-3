From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP:Refactor Idris packaging infrastructure
Date: Tue, 07 Nov 2017 18:05:40 +0000
Message-ID: <31327.rc149454926@nixpkgs.nixlore.dev>
In-Reply-To: <31327.patch.947e7d80b41d@nixpkgs.nixlore.dev>
References: <31327@nixpkgs.nixlore.dev> <31327.patch.947e7d80b41d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31327#discussion_r149454926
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

Won't this overwrite a user-set `IDRIS_LIBRARY_PATH`?
