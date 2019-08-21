From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bump libosinfo packages
Date: Wed, 21 Aug 2019 17:15:35 +0000
Message-ID: <67147.rc316301850@nixpkgs.nixlore.dev>
In-Reply-To: <67147.rc316149228@nixpkgs.nixlore.dev>
References: <67147@nixpkgs.nixlore.dev> <67147.rc316149228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67147#discussion_r316301850
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libosinfo/default.nix b/pkgs/development/libraries/libosinfo/default.nix
> @@ -19,21 +19,6 @@ stdenv.mkDerivation rec {
>    buildInputs = [ glib libsoup libxml2 libxslt ];
>    checkInputs = [ check curl perl ];
>  
> -  patches = [
> -    ./osinfo-db-data-dir.patch

i was able to remove the patchShebangs altogether, the package doesn't export any scripts that i can see, and still builds without the help of a manual patchShebang call.
