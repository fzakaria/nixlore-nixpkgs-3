From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add darwin support
Date: Wed, 23 May 2018 13:35:49 +0000
Message-ID: <40990.rc190247932@nixpkgs.nixlore.dev>
In-Reply-To: <40990.patch.e413943ebad2@nixpkgs.nixlore.dev>
References: <40990@nixpkgs.nixlore.dev> <40990.patch.e413943ebad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40990#discussion_r190247932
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

This needs to be a native binary instead of a script because otherwise `sandbox-exec` will replace the interpreter with `/bin/sh` instead of using `stdenv.shell`. This might be a security feature, I could repro the behaviour even when using `/bin/bash` as the interpreter, in fact it will use `/bin/sh` as the interpreter even when the first two bytes aren't `#!`, as long as they're not any of the Mach-O byte signatures.
