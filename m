From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: fix widevine
Date: Fri, 03 May 2019 05:17:27 +0000
Message-ID: <60833.rc280664949@nixpkgs.nixlore.dev>
In-Reply-To: <60833.patch.c28eb26100e2@nixpkgs.nixlore.dev>
References: <60833@nixpkgs.nixlore.dev> <60833.patch.c28eb26100e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60833#discussion_r280664949
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
> @@ -1,8 +1,47 @@
> [...]
> +{ stdenv, mkChromiumDerivation, channel, upstream-info, gcc, glib, nspr, nss, patchelfUnstable, enableWideVine }:
>  
>  with stdenv.lib;
>  
> -mkChromiumDerivation (base: rec {
> +let
> +  mkrpath = p: "${makeSearchPathOutput "lib" "lib64" p}:${makeLibraryPath p}";
> +  widevine = stdenv.mkDerivation {

Could use some suggestions about whether this is the best way to go about this. I've essentially copied the code of the widevine plugin here.
