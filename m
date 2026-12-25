From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: fix build
Date: Fri, 25 Dec 2026 18:22:32 +0000
Message-ID: <607306.rc5056506163@nixpkgs.nixlore.dev>
In-Reply-To: <607306.patch.31329f5e786e@nixpkgs.nixlore.dev>
References: <607306@nixpkgs.nixlore.dev> <607306.patch.31329f5e786e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607306#discussion_r5056506163
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/iosevka/package.nix b/pkgs/by-name/io/iosevka/package.nix
> @@ -119,7 +119,7 @@ buildNpmPackage rec {
>      runHook preBuild
>  
>      # pipe to cat to disable progress bar
> -    npm run build --no-update-notifier --targets ttf::"$pname" -- --jCmd=$NIX_BUILD_CORES --verbosity=9 | cat
> +    npm run build --no-update-notifier -- --targets ttf::"$pname" --jCmd=$NIX_BUILD_CORES --verbosity=9 | cat

I also think `--targets` can be removed, ref. https://github.com/be5invis/iosevka/blob/main/doc/custom-build.md#customized-build, and that is what I did in #607305, which build fine
