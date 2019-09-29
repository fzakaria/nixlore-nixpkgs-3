From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Sun, 29 Sep 2019 12:18:23 +0000
Message-ID: <68608.rc329351587@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#discussion_r329351587
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grilo-plugins/default.nix b/pkgs/development/libraries/grilo-plugins/default.nix
> @@ -36,6 +38,21 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  patches = [
> +    # grl-chromaprint requires the following GStreamer elements:
> +    # * fakesink (gstreamer)
> +    # * playbin (gst-plugins-base)
> +    # * chromaprint (gst-plugins-bad)
> +    (substituteAll {
> +      src = ./chromaprint-gst-plugins.patch;

need to stage the patch, (though it's wip anyway)
