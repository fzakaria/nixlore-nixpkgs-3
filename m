From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chuck: 1.3.5.2 -> 1.4.0.0
Date: Wed, 31 Jul 2019 06:24:57 +0000
Message-ID: <64018.rc309055238@nixpkgs.nixlore.dev>
In-Reply-To: <64018.patch.695749c59dcf@nixpkgs.nixlore.dev>
References: <64018@nixpkgs.nixlore.dev> <64018.patch.695749c59dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64018#discussion_r309055238
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/chuck/default.nix b/pkgs/applications/audio/chuck/default.nix
> @@ -17,14 +17,13 @@ stdenv.mkDerivation rec {
> [...]
>    NIX_LDFLAGS = lib.optional stdenv.isDarwin "-framework MultitouchSupport";
>  
>    postPatch = ''
> -    substituteInPlace src/makefile --replace "/usr/bin" "$out/bin"
> -    substituteInPlace src/makefile.osx \
> +    substituteInPlace src/core/makefile.x/makefile.osx \
>        --replace "weak_framework" "framework" \
>        --replace "MACOSX_DEPLOYMENT_TARGET=10.5" "MACOSX_DEPLOYMENT_TARGET=$MACOSX_DEPLOYMENT_TARGET"

```suggestion
      --replace "MACOSX_DEPLOYMENT_TARGET=10.9" "MACOSX_DEPLOYMENT_TARGET=$MACOSX_DEPLOYMENT_TARGET"
```

This will match the changes in the archive
