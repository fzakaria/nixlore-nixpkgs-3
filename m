From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin build on hydra
Date: Sun, 29 Jul 2018 02:33:46 +0000
Message-ID: <44181.rc205958995@nixpkgs.nixlore.dev>
In-Reply-To: <44181.patch.07254dfe7440@nixpkgs.nixlore.dev>
References: <44181@nixpkgs.nixlore.dev> <44181.patch.07254dfe7440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44181#discussion_r205958995
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -113,13 +169,15 @@ stdenv.mkDerivation rec {
> [...]
>      python
>      unzip
>      makeWrapper
>      which
>      customBash
> -  ] ++ lib.optionals (stdenv.isDarwin) [ libcxx CoreFoundation CoreServices Foundation ];
> +    binutils
> +  ] ++ lib.optionals (stdenv.isDarwin) [ cctools clang Libsystem libcxx CoreFoundation CoreServices Foundation ];

https://github.com/NixOS/nixpkgs/pull/42832/files#r199536836

> Clang shouldn't be needed - it will be provided by stdenv.

Is there no way of having a stdenv with gcc instead of clang on darwin? If so, should I replace all instances of `${clang}` with `${stdenv.cc}`?
