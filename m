From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add darwin support
Date: Thu, 24 May 2018 03:29:57 +0000
Message-ID: <40990.rc190457425@nixpkgs.nixlore.dev>
In-Reply-To: <40990.rc190249879@nixpkgs.nixlore.dev>
References: <40990@nixpkgs.nixlore.dev> <40990.rc190249879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40990#discussion_r190457425
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -25,21 +27,52 @@ stdenv.mkDerivation rec {
> [...]
> +      execve("${bash}/bin/bash", argv, environ);
> +      return 0;
> +    }
>    '';
> 
> -  postPatch = ''
> +  postPatch = stdenv.lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    export NIX_LDFLAGS="$NIX_LDFLAGS -F${CoreFoundation}/Library/Frameworks -F${CoreServices}/Library/Frameworks -F${Foundation}/Library/Frameworks"

I need to specify it in the `postPatch` so I can use the updated flags to patch the build commands.
