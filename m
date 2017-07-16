From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 59.0.3071.109 -> 59.0.3071.115
Date: Sun, 16 Jul 2017 11:01:02 +0000
Message-ID: <27399.rc127604213@nixpkgs.nixlore.dev>
In-Reply-To: <27399.rc127603739@nixpkgs.nixlore.dev>
References: <27399@nixpkgs.nixlore.dev> <27399.rc127603739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27399#discussion_r127604213
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -57,7 +60,7 @@ let
>      in attrs: concatStringsSep " " (attrValues (mapAttrs toFlag attrs));
>  
>    gnSystemLibraries = [
> -    "flac" "libwebp" "snappy" "yasm"
> +    "ffmpeg" "flac" "harfbuzz-ng" "libwebp" "libxslt" "yasm" "snappy" # "libpng" "libjpeg"

They are both causing build errors. If somebody were to fix and integrate them, that would be awesome.
