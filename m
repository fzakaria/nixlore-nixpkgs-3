From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phantomjs2: fix references to qt plugins
Date: Fri, 25 Aug 2017 13:52:17 +0000
Message-ID: <28515.rc135263418@nixpkgs.nixlore.dev>
In-Reply-To: <28515.rc135012068@nixpkgs.nixlore.dev>
References: <28515@nixpkgs.nixlore.dev> <28515.rc135012068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28515#discussion_r135263418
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

@Mic92 `QT_QPA_PLATFORM_PLUGIN_PATH` doesn't get any value. Our Qt is patched to search in the system and user environments for plugins (platform or otherwise). Installation simple ensures that the required plugins are installed in one of those places.

I think it should be OK for you to set that variable in `shellHook`.
