From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: propagate makeWrapper arguments
Date: Sat, 11 Apr 2020 18:18:44 +0000
Message-ID: <83321.rc407094417@nixpkgs.nixlore.dev>
In-Reply-To: <83321.rc407058466@nixpkgs.nixlore.dev>
References: <83321@nixpkgs.nixlore.dev> <83321.rc407058466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83321#discussion_r407094417
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4321,6 +4322,7 @@ in {
>      stdenv = if stdenv.isDarwin then pkgs.clangStdenv else pkgs.stdenv;
>      inherit (pkgs.darwin.apple_sdk.frameworks) Cocoa;
>      inherit (pkgs) pkgconfig;
> +    inherit (pkgs.qt5) wrapQtAppsHook;

Oh, I see now: it's the python 2 version! I'll fix it by I guess it will be removed soon enough.
