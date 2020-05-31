From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] validatePkgConfig: init
Date: Sun, 31 May 2020 18:45:33 +0000
Message-ID: <87866.rc432973223@nixpkgs.nixlore.dev>
In-Reply-To: <87866.rc432958559@nixpkgs.nixlore.dev>
References: <87866@nixpkgs.nixlore.dev> <87866.rc432958559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87866#discussion_r432973223
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -501,6 +501,10 @@ in
>  
>    iconConvTools = callPackage ../build-support/icon-conv-tools {};
>  
> +  validatePkgConfig = makeSetupHook
> +    { deps = [ findutils pkgconfig ]; }

Thanks! Fixed.
