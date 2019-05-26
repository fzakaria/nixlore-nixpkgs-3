From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt 5.12.0 -> 5.12.3 WIP
Date: Sun, 26 May 2019 20:34:30 +0000
Message-ID: <60119.rc287613512@nixpkgs.nixlore.dev>
In-Reply-To: <60119.patch.a45a32bf8c02@nixpkgs.nixlore.dev>
References: <60119@nixpkgs.nixlore.dev> <60119.patch.a45a32bf8c02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60119#discussion_r287613512
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12717,7 +12717,7 @@ in
>        inherit stdenv fetchurl fetchFromGitHub makeSetupHook;
>        bison = bison2; # error: too few arguments to function 'int yylex(...
>        inherit cups;
> -      harfbuzz = harfbuzzFull;
> +      inherit harfbuzz;

This should be under `qt512` in order for `qtbase` to pass `configurePhase`.
