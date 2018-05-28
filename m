From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add darwin support
Date: Mon, 28 May 2018 05:53:19 +0000
Message-ID: <40990.rc191116458@nixpkgs.nixlore.dev>
In-Reply-To: <40990.rc190247932@nixpkgs.nixlore.dev>
References: <40990@nixpkgs.nixlore.dev> <40990.rc190247932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40990#discussion_r191116458
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/default.nix b/pkgs/development/tools/build-managers/bazel/default.nix
> @@ -25,21 +27,52 @@ stdenv.mkDerivation rec {
> [...]
> +  patches = lib.optionals (stdenv.hostPlatform.isDarwin) [ ./darwin.patch ] ++ lib.optionals (enableNixHacks) [ ./nix-hacks.patch ];
>  
>    # Bazel expects several utils to be available in Bash even without PATH. Hence this hack.
>  
> -  customBash = writeScriptBin "bash" ''
> -    #!${stdenv.shell}
> -    PATH="$PATH:${lib.makeBinPath [ coreutils ]}" exec ${bash}/bin/bash "$@"
> +  customBash = writeCBin "bash" ''

See https://github.com/NixOS/nixpkgs/pull/40990#issuecomment-392421415 .
