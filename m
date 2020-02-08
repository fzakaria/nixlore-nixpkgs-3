From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sane module: support overriding config files
Date: Sat, 08 Feb 2020 19:38:31 +0000
Message-ID: <78773.rc376729454@nixpkgs.nixlore.dev>
In-Reply-To: <78773.rc376717083@nixpkgs.nixlore.dev>
References: <78773@nixpkgs.nixlore.dev> <78773.rc376717083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78773#discussion_r376729454
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/config.nix b/pkgs/applications/graphics/sane/config.nix
> @@ -33,6 +33,14 @@ stdenv.mkDerivation {
>    phases = "installPhase";
>  
>    installPhase = ''
> +    function symlink () {
> +      local target=$1 linkname=$2
> +      if [ -e "$linkname" ]; then
> +        echo "warning: conflict for $linkname. Overriding."

I wanted to do that, then changed my mind because it is very confusing to only have $target. Maybe `Overriding $(readlink $linkname) with $target` ?
