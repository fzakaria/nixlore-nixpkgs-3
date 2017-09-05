From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfpx: fix build with gcc6
Date: Tue, 05 Sep 2017 15:41:53 +0000
Message-ID: <28972.rc137027422@nixpkgs.nixlore.dev>
In-Reply-To: <28972.patch.f18f49eb7ea9@nixpkgs.nixlore.dev>
References: <28972@nixpkgs.nixlore.dev> <28972.patch.f18f49eb7ea9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28972#discussion_r137027422
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfpx/default.nix b/pkgs/development/libraries/libfpx/default.nix
> @@ -11,6 +11,13 @@ stdenv.mkDerivation rec {
>    # Darwin gets misdetected as Windows without this
>    NIX_CFLAGS_COMPILE = if stdenv.isDarwin then "-D__unix" else null;
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/media-libs/libfpx/files/libfpx-1.3.1_p6-gcc6.patch";

Please refer to a commit, otherwise the url will break if gentoo removes the patch.
