From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for macos
Date: Fri, 07 Apr 2017 08:01:02 +0000
Message-ID: <24700.rc110336175@nixpkgs.nixlore.dev>
In-Reply-To: <24700.patch.da1d13bc0791@nixpkgs.nixlore.dev>
References: <24700@nixpkgs.nixlore.dev> <24700.patch.da1d13bc0791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24700#discussion_r110336175
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/2.14.nix b/pkgs/development/libraries/webkitgtk/2.14.nix
> @@ -37,24 +61,40 @@ stdenv.mkDerivation rec {
>    cmakeFlags = [
>    "-DPORT=GTK"
>    "-DUSE_LIBHYPHEN=0"
> -  "-DENABLE_GLES2=ON"
> -  ];
> +  ] ++ (if stdenv.isDarwin then [

Use of `stdenv.lib.optionals (stdenv.isDarwin) [...]` is a much nicer syntax that avoids parenthesis nesting and plays well with additions for other platforms.
