From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin build on hydra
Date: Mon, 02 Jul 2018 15:32:39 +0000
Message-ID: <42832.rc199536836@nixpkgs.nixlore.dev>
In-Reply-To: <42832.patch.cd3723bd045d@nixpkgs.nixlore.dev>
References: <42832@nixpkgs.nixlore.dev> <42832.patch.cd3723bd045d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42832#discussion_r199536836
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -67,29 +454,29 @@ stdenv.mkDerivation rec {
> [...]
>      zip
>      python
>      unzip
>      makeWrapper
>      which
>      customBash
> -  ] ++ lib.optionals (stdenv.isDarwin) [ libcxx CoreFoundation CoreServices Foundation ];
> +  ] ++ lib.optionals (stdenv.isDarwin) [ cctools clang libcxx CoreFoundation CoreServices Foundation ];

Clang shouldn't be needed - it will be provided by stdenv.
