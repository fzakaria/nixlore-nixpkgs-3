From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gargoyle: init at 2017-03-12
Date: Sun, 19 Mar 2017 03:32:18 +0000
Message-ID: <24032.rc106797206@nixpkgs.nixlore.dev>
In-Reply-To: <24032.r27739422@nixpkgs.nixlore.dev>
References: <24032@nixpkgs.nixlore.dev> <24032.r27739422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24032#discussion_r106797206
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/jam/default.nix b/pkgs/development/tools/build-managers/jam/default.nix
> @@ -1,11 +1,5 @@
> [...]
> -  bindir = if stdenv.system == "i686-linux" then "bin.linuxx86"
> -    else if stdenv.system == "x86_64-linux" then "bin.linux"
> -    else throw "Unsupported platform by now";
> -in
> -
>  stdenv.mkDerivation {
>    name = "jam-2.5";
>    src = fetchurl {

 url = ftp://ftp.perforce.com/jam/${name}.tar;
Makes it easier for when version changes; change one version area verses two
