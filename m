From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueman: fix python wrapper mockup
Date: Tue, 15 Aug 2017 13:39:10 +0000
Message-ID: <28275.rc133191233@nixpkgs.nixlore.dev>
In-Reply-To: <28275.rc133127454@nixpkgs.nixlore.dev>
References: <28275@nixpkgs.nixlore.dev> <28275.rc133127454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28275#discussion_r133191233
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

@abbradar ah I forgot about that. Awhile ago I restricted `wrapPythonPrograms` to look only in `$out/bin` instead of the whole `$out`. Maybe it would make sense to revert that or indeed explicitly include `$out/libexec`.
