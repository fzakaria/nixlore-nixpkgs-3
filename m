From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] jasper: mark as vulnerable
Date: Tue, 19 Nov 2019 10:48:27 +0000
Message-ID: <73586.rc347853460@nixpkgs.nixlore.dev>
In-Reply-To: <73586.patch.9aa62321ea9c@nixpkgs.nixlore.dev>
References: <73586@nixpkgs.nixlore.dev> <73586.patch.9aa62321ea9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73586#discussion_r347853460
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
> @@ -31,11 +31,11 @@ in stdenv.mkDerivation rec {
> [...]
>  
> -  propagatedBuildInputs = [ glib libtiff libjpeg libpng jasper ];
> +  propagatedBuildInputs = [ glib libtiff libjpeg libpng ];
>  
>    mesonFlags = [
>      "-Ddocs=true"
> -    "-Djasper=true"
> +    "-Djasper=false"

Jasper is off by default so you can just drop this line.
