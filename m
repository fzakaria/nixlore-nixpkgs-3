From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Wed, 28 Nov 2018 19:28:52 +0000
Message-ID: <48803.rc237228058@nixpkgs.nixlore.dev>
In-Reply-To: <48803.rc237214151@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev> <48803.rc237214151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#discussion_r237228058
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -48,14 +51,17 @@ in lib.init bootStages ++ [
> [...]
>  
>        extraNativeBuildInputs = old.extraNativeBuildInputs
>          ++ lib.optionals
>               (hostPlatform.isLinux && !buildPlatform.isLinux)
>               [ buildPackages.patchelf buildPackages.paxctl ]
> +        ++ lib.optionals
> +             (hostPlatform.isDarwin && buildPlatform.isDarwin)
> +             [ buildPackages.clang ]

Ahhh. So cctools as uses clangs own assembler. But we cannot make that a proper dependency very easily because that gives us all sorts of cyclic dependencies.

At the very least, this should be just a `hostPlatform.isDarwin` condition, because cctools-port builds fine on linux and has the same issue.
