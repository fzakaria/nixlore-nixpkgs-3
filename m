From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueman: fix python wrapper mockup
Date: Tue, 15 Aug 2017 12:05:14 +0000
Message-ID: <28275.rc133173762@nixpkgs.nixlore.dev>
In-Reply-To: <28275.rc133127454@nixpkgs.nixlore.dev>
References: <28275@nixpkgs.nixlore.dev> <28275.rc133127454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28275#discussion_r133173762
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bluetooth/blueman/default.nix b/pkgs/tools/bluetooth/blueman/default.nix
> @@ -31,10 +31,11 @@ in stdenv.mkDerivation rec {
>  
>    configureFlags = [ (lib.enableFeature withPulseAudio "pulseaudio") ];
>  
> -  preFixup = ''
> +  # This mimics ../../../development/interpreters/python/wrap.sh
> +  postFixup = ''
>      makeWrapperArgs="--prefix PATH ':' ${binPath}"

Yes, but I thought wrapPythonPrograms adds `$out` to `PATH` already.
