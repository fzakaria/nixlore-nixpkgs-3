From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phantomjs2: fix references to qt plugins
Date: Thu, 24 Aug 2017 15:02:53 +0000
Message-ID: <28515.rc135040814@nixpkgs.nixlore.dev>
In-Reply-To: <28515.rc135012068@nixpkgs.nixlore.dev>
References: <28515@nixpkgs.nixlore.dev> <28515.rc135012068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28515#discussion_r135040814
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/phantomjs2/default.nix b/pkgs/development/tools/phantomjs2/default.nix
> @@ -104,6 +104,10 @@ in stdenv.mkDerivation rec {
>      rm -r ../__nix_qt5__
>    '';
>  
> +  postFixup = ''

@ttuegel what value will QT_QPA_PLATFORM_PLUGIN_PATH have when installed. Is it possible to set a reasonable value in `nix-shell` (by using `shellHook`)?
