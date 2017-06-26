From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make hash-breaking cleanups avoided in #26007
Date: Mon, 26 Jun 2017 22:02:06 +0000
Message-ID: <26881.rc124133418@nixpkgs.nixlore.dev>
In-Reply-To: <26881.rc124132397@nixpkgs.nixlore.dev>
References: <26881@nixpkgs.nixlore.dev> <26881.rc124132397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26881#discussion_r124133418
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -17,7 +16,7 @@ stdenv.mkDerivation rec {
>      sha256 = "c3e5e9fdd5004dcb542feda5ee4f0ff0744628baf8ed2dd5d66f8ca1197cb1a1";
>    };
>  
> -  postPatch = stdenv.lib.optionalString stdenv.isDarwin ''
> +  postPatch = stdenv.lib.optionalString hostPlatform.isDarwin ''
>      substituteInPlace configure \
>        --replace '/usr/bin/libtool' 'ar' \

@copumpkin you're looking at the person that just ran `s/stdenv\.is/hostPlatform.is/g' :D.

In seriousness, looks like `libtool` is being replaced with `ar`, which is kind of sketchy? I'd guess:
 - `libtool` should continue to be used where possible, though certainly not impurely
 - `ar` should be replaced with `$AR`
 - Is this impurity still there upstream? The Linux build doesn't fail with sandboxing at least, and I doubt the e.g. homebrew people want that hard-coded.
