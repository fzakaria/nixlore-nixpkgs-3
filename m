From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Even more android fixes
Date: Sat, 23 Jun 2018 16:37:08 +0000
Message-ID: <42412.rc197616887@nixpkgs.nixlore.dev>
In-Reply-To: <42412.rc197616028@nixpkgs.nixlore.dev>
References: <42412@nixpkgs.nixlore.dev> <42412.rc197616028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42412#discussion_r197616887
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/androidndk-pkgs.nix b/pkgs/development/mobile/androidenv/androidndk-pkgs.nix
> @@ -84,6 +84,7 @@ rec {
>            $out/bin/${targetPlatform.config}-g++ \
>            -e '130i    extraBefore+=(-Wl,--fix-cortex-a8)' \
>            -e 's|^(extraBefore=)\(\)$|\1(${builtins.toString flags})|'
> +        echo "-no-pie" >> $out/nix-support/cc-cflags

Yeah sounds good. I'd maybe put it in the `extraBefore` thing above, but fine either way.
