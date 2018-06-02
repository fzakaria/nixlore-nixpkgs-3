From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable installing frameworks for qt
Date: Sat, 02 Jun 2018 18:47:53 +0000
Message-ID: <40187.rc192567192@nixpkgs.nixlore.dev>
In-Reply-To: <40187.rc192563724@nixpkgs.nixlore.dev>
References: <40187@nixpkgs.nixlore.dev> <40187.rc192563724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40187#discussion_r192567192
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/mkDerivation.nix b/pkgs/development/libraries/qt-5/mkDerivation.nix
> @@ -16,6 +16,9 @@ let
>        optional (!debug) "-DQT_NO_DEBUG"
>        ++ lib.toList (args.NIX_CFLAGS_COMPILE or []);
>  
> +    configureFlags = [ "-no-framework" ]
> +                  ++ (args.configureFlags or []);

Thank you for fixing this in dcea0913e5e66f44660b5de7451672bebee7b871!

/cc @vcunat Although this is a mass rebuild in `master`, and most packages were building with `-no-framework` because `configure` usually ignores unknown flags, so it might be better to revert this from `master`, merge `staging`, and then apply this to `staging`.
