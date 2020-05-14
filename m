From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix expectation of MKLROOT being set in pkg-config files
Date: Thu, 14 May 2020 17:42:14 +0000
Message-ID: <87789.rc425318292@nixpkgs.nixlore.dev>
In-Reply-To: <87789.rc425306688@nixpkgs.nixlore.dev>
References: <87789@nixpkgs.nixlore.dev> <87789.rc425306688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87789#discussion_r425318292
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -139,6 +151,11 @@ in stdenvNoCC.mkDerivation {
>      install_name_tool -change @rpath/libtbbmalloc.dylib $out/lib/libtbbmalloc.dylib $out/lib/libtbbmalloc_proxy.dylib
>    '';
>  
> +  # Validate pkgconfig files, since they break often on updates.

That's a great idea! I already looked whether there is such a hook before submitting this PR. I'll give it a try tomorrow or coming weekend.
