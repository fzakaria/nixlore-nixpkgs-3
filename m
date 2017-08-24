From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phantomjs2: fix references to qt plugins
Date: Thu, 24 Aug 2017 13:20:21 +0000
Message-ID: <28515.rc135012068@nixpkgs.nixlore.dev>
In-Reply-To: <28515.patch.70b186f9ebef@nixpkgs.nixlore.dev>
References: <28515@nixpkgs.nixlore.dev> <28515.patch.70b186f9ebef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28515#discussion_r135012068
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/phantomjs2/default.nix b/pkgs/development/tools/phantomjs2/default.nix
> @@ -104,6 +104,10 @@ in stdenv.mkDerivation rec {
>      rm -r ../__nix_qt5__
>    '';
>  
> +  postFixup = ''

The default `QT_QPA_PLATFORM_PLUGIN_PATH` is set automatically by the library. Wrapping Qt applications breaks desktop integration. The "missing plugin" problem is solved by installing the package into an environment.
