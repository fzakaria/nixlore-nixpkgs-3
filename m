From: "nspin" <nspin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Docker-related cross-compilation fixes
Date: Mon, 16 Sep 2019 14:08:35 +0000
Message-ID: <68900.rc324695744@nixpkgs.nixlore.dev>
In-Reply-To: <68900.patch.c59e9a0ce51f@nixpkgs.nixlore.dev>
References: <68900@nixpkgs.nixlore.dev> <68900.patch.c59e9a0ce51f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68900#discussion_r324695744
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -183,7 +196,7 @@ rec {
>      '';
>  
>      preFixup = ''
> -      find $out -type f -exec remove-references-to -t ${go} -t ${stdenv.cc.cc} '{}' +
> +      find $out -type f -exec remove-references-to -t ${go.nativeDrv or go} -t ${stdenv.cc.cc} '{}' +

In the case of cross-compilation, `go` refers to the host derivation, but we need the build derivation. `.nativeDrv` is only present when we're cross-compiling (this is the result of an optimization in `splice.nix`).

There are many similar cases in nixpkgs where a native dependency is meant to be interpolated into a string. For example, grep for `remove-references-to -t ${go}`. As in the case above, this does not work when cross-compiling.

There are no explicit references to `.nativeDrv` like this in nixpkgs. Such explicit references don't feel like the right solution here, especially considering the fact that the `.nativeDrv` attribute is unstable, and will someday be renamed to `pkgBuildHost`. Should we add library functions to wrap explicit access?
