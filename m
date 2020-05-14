From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix expectation of MKLROOT being set in pkg-config files
Date: Thu, 14 May 2020 17:54:30 +0000
Message-ID: <87789.rc425326863@nixpkgs.nixlore.dev>
In-Reply-To: <87789.rc425306688@nixpkgs.nixlore.dev>
References: <87789@nixpkgs.nixlore.dev> <87789.rc425306688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87789#discussion_r425326863
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -139,6 +151,11 @@ in stdenvNoCC.mkDerivation {
>      install_name_tool -change @rpath/libtbbmalloc.dylib $out/lib/libtbbmalloc.dylib $out/lib/libtbbmalloc_proxy.dylib
>    '';
>  
> +  # Validate pkgconfig files, since they break often on updates.

Sounds good; in the meantime this is already a material improvement, so I'm going to merge this and we can do the larger fix in a follow up. Can you send a 20.03 backport PR, too?
