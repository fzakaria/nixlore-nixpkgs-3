From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phantomjs2: fix references to qt plugins
Date: Fri, 25 Aug 2017 13:49:30 +0000
Message-ID: <28515.rc135262830@nixpkgs.nixlore.dev>
In-Reply-To: <28515.rc135012068@nixpkgs.nixlore.dev>
References: <28515@nixpkgs.nixlore.dev> <28515.rc135012068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28515#discussion_r135262830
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

@cocreature No, unfortunately. I don't know how to support `nix-shell` and desktop integration for Qt applications at the same time. If we set paths in a wrapper, then `nix-shell` works, but the applications break under a desktop environment. If we don't set paths in the wrapper, the opposite.
