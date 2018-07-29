From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin build on hydra
Date: Sun, 29 Jul 2018 07:59:44 +0000
Message-ID: <44181.rc205964518@nixpkgs.nixlore.dev>
In-Reply-To: <44181.rc205958995@nixpkgs.nixlore.dev>
References: <44181@nixpkgs.nixlore.dev> <44181.rc205958995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44181#discussion_r205964518
X-GitHub-Login: LnL7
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

yes, `gccStdenv` or `clangStdenv` for the reverse on linux.
