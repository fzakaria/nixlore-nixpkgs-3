From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Even more android fixes
Date: Sat, 23 Jun 2018 16:03:27 +0000
Message-ID: <42412.rc197616028@nixpkgs.nixlore.dev>
In-Reply-To: <42412.patch.5000cc555eb3@nixpkgs.nixlore.dev>
References: <42412@nixpkgs.nixlore.dev> <42412.patch.5000cc555eb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42412#discussion_r197616028
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/androidndk-pkgs.nix b/pkgs/development/mobile/androidenv/androidndk-pkgs.nix
> @@ -84,6 +84,7 @@ rec {
>            $out/bin/${targetPlatform.config}-g++ \
>            -e '130i    extraBefore+=(-Wl,--fix-cortex-a8)' \
>            -e 's|^(extraBefore=)\(\)$|\1(${builtins.toString flags})|'
> +        echo "-no-pie" >> $out/nix-support/cc-cflags

/cc @Ericson2314 Is this okay to do globally?
