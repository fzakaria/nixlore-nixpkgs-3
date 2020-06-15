From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: propagate makeWrapper arguments
Date: Mon, 15 Jun 2020 08:18:34 +0000
Message-ID: <83321.rc440005644@nixpkgs.nixlore.dev>
In-Reply-To: <83321.rc416230769@nixpkgs.nixlore.dev>
References: <83321@nixpkgs.nixlore.dev> <83321.rc416230769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83321#discussion_r440005644
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/2.nix b/pkgs/development/python-modules/matplotlib/2.nix
> @@ -43,7 +43,9 @@ buildPythonPackage rec {
>  
>    buildInputs = [ which sphinx ]
>      ++ stdenv.lib.optional enableGhostscript ghostscript
> -    ++ stdenv.lib.optional stdenv.isDarwin [ Cocoa ];
> +    ++ stdenv.lib.optional stdenv.isDarwin Cocoa
> +    ++ stdenv.lib.optional enableQt wrapQtAppsHook

Thank you, I messed up again when rebasing. I should be more careful when working from multiples computers.
