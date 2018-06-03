From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable installing frameworks for qt
Date: Sun, 03 Jun 2018 07:01:47 +0000
Message-ID: <40187.rc192579337@nixpkgs.nixlore.dev>
In-Reply-To: <40187.rc192563724@nixpkgs.nixlore.dev>
References: <40187@nixpkgs.nixlore.dev> <40187.rc192563724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40187#discussion_r192579337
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

@vcunat has cancelled them to free up resources for `staging` builds; there should be no manually cancelled builds once `staging` is merged.
