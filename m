From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueman: fix python wrapper mockup
Date: Tue, 15 Aug 2017 15:19:25 +0000
Message-ID: <28275.rc133217805@nixpkgs.nixlore.dev>
In-Reply-To: <28275.rc133185639@nixpkgs.nixlore.dev>
References: <28275@nixpkgs.nixlore.dev> <28275.rc133185639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28275#discussion_r133217805
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bluetooth/blueman/default.nix b/pkgs/tools/bluetooth/blueman/default.nix
> @@ -31,10 +31,11 @@ in stdenv.mkDerivation rec {
>  
>    configureFlags = [ (lib.enableFeature withPulseAudio "pulseaudio") ];
>  
> -  preFixup = ''
> +  postFixup = ''

Because this package includes wrapGAppsHooks. If you wrap in preFixup, then wrapGAppsHooks wraps both the executable and its wrapper. This gives the insane wrappers chain described in #28260.

Now that I write it, I wonder why the same does not occur with wrapPythonProgramsIn. Maybe because it only wraps python scripts, not bash wrappers ?
[edit] Yes, that's the case: https://github.com/NixOS/nixpkgs/blob/c473d90ab7b738ac29e6591365a4e6da2ed85a3a/pkgs/development/interpreters/python/wrap.sh#L59-L60
