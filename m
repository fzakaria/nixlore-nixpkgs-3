From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] handbrake: allow building from checkout
Date: Tue, 19 May 2020 12:34:33 +0000
Message-ID: <88127.rc427265976@nixpkgs.nixlore.dev>
In-Reply-To: <88127.patch.423296fc3543@nixpkgs.nixlore.dev>
References: <88127@nixpkgs.nixlore.dev> <88127.patch.423296fc3543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88127#discussion_r427265976
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -73,25 +100,15 @@ stdenv.mkDerivation rec {
> [...]
> -    sed -e 's/^[[:space:]]*\(meson\|ninja\|nasm\)[[:space:]]*= ToolProbe.*$//g' \
> -        -e '/    ## Additional library and tool checks/,/    ## MinGW specific library and tool checks/d' \
> -        -i make/configure.py
> -  '';
> +  enableParallelBuilding = true;
>  
>    configureFlags = [
> +    "--harden"

I'm not against this because I don't know what this is but it'd be nice to have a comment above this.
