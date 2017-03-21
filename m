From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt58: enable darwin compatibility
Date: Tue, 21 Mar 2017 03:21:25 +0000
Message-ID: <24139.rc107065736@nixpkgs.nixlore.dev>
In-Reply-To: <24139.patch.b97dd5f560ce@nixpkgs.nixlore.dev>
References: <24139@nixpkgs.nixlore.dev> <24139.patch.b97dd5f560ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24139#discussion_r107065736
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.8/qtbase/default.nix b/pkgs/development/libraries/qt-5/5.8/qtbase/default.nix
> @@ -218,27 +262,24 @@ stdenv.mkDerivation {
> [...]
>  
>      # Don't move .prl files on darwin because they end up in
>      # "dev/lib/Foo.framework/Foo.prl" which interferes with subsequent
>      # use of lndir in the qtbase setup-hook. On Linux, the .prl files
>      # are in lib, and so do not cause a subsequent recreation of deep
>      # framework directory trees.
> -    + lib.optionalString stdenv.isDarwin ''
> +    '' + lib.optionalString stdenv.isDarwin ''

Why move the quotes around here and 9 lines above?
