From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fceux: adding optional gtk ui
Date: Sun, 30 Sep 2018 02:35:59 +0000
Message-ID: <47543.rc221445605@nixpkgs.nixlore.dev>
In-Reply-To: <47543.patch.54e7e2b35ca9@nixpkgs.nixlore.dev>
References: <47543@nixpkgs.nixlore.dev> <47543.patch.54e7e2b35ca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47543#discussion_r221445605
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/fceux/default.nix b/pkgs/misc/emulators/fceux/default.nix
> @@ -10,7 +16,7 @@ stdenv.mkDerivation {
>  
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [
> -    scons zlib SDL lua5_1
> +    scons zlib SDL lua5_1 enableGtk gtk2

This should use stdenv.lib.optional
