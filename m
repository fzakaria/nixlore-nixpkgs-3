From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: Fix build with pkgsMusl.
Date: Thu, 16 May 2019 02:49:34 +0000
Message-ID: <61574.rc284521840@nixpkgs.nixlore.dev>
In-Reply-To: <61574.rc284502625@nixpkgs.nixlore.dev>
References: <61574@nixpkgs.nixlore.dev> <61574.rc284502625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61574#discussion_r284521840
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -15,7 +17,7 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "bin" "dev" "out" "man" ];
>  
> -  depsBuildBuild = [ buildPackages.stdenv.cc ];
> +  depsBuildBuild = [ buildPackages.stdenv.cc autoconf automake libtool ];

I suppose they will not go away; in fact I'm not quite sure why it works without them on glibc.

Given that the current `src` is a release tarball, it probably has a pre-generated `configure` script, which should make them unnecessary; but I'm not sure why on musl that one isn't good enough.

Not relying on the pre-generated `configure` script may be generally preferrable by the way, because it allows swapping out the `src` to use e.g. a git repository (which often doesn't have pre-generated `configure`), and is something people often do in overrides to test newer versions.

In any case, they are `depsBuildBuild`, so build-only and don't make it into the closure.
