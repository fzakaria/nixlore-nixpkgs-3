From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidndk-pkgs: Fix cc-wrapper flags
Date: Tue, 02 Apr 2019 18:11:34 +0000
Message-ID: <58828.rc271432960@nixpkgs.nixlore.dev>
In-Reply-To: <58828.rc271431577@nixpkgs.nixlore.dev>
References: <58828@nixpkgs.nixlore.dev> <58828.rc271431577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58828#discussion_r271432960
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/androidndk-pkgs.nix b/pkgs/development/mobile/androidenv/androidndk-pkgs.nix
> @@ -91,8 +91,7 @@ rec {
>            $out/bin/${stdenv.targetPlatform.config}-c++ \
>            $out/bin/${stdenv.targetPlatform.config}-gcc \
>            $out/bin/${stdenv.targetPlatform.config}-g++ \
> -          -e '130i    extraBefore+=(-Wl,--fix-cortex-a8)' \
> -          -e 's|^(extraBefore=)\(\)$|\1(${builtins.toString flags})|'
> +          -e 's|^(extraBefore=)\((.*)\)$|\1(\2 -Wl,--fix-cortex-a8 ${builtins.toString flags})|'

@matthewbauer yeah tbh I forgot about `$out/nix-support/cc-cflags`. Either is fine, but the more ambitious stuff should be done on master not 18.09
