From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlton: darwin bootstrap fixes
Date: Sun, 25 Sep 2016 11:01:50 +0000
Message-ID: <18930.rc80379350@nixpkgs.nixlore.dev>
In-Reply-To: <18930.patch.3835a1917fe0@nixpkgs.nixlore.dev>
References: <18930@nixpkgs.nixlore.dev> <18930.patch.3835a1917fe0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18930#discussion_r80379350
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mlton/default.nix b/pkgs/development/compilers/mlton/default.nix
> @@ -83,6 +85,11 @@ stdenv.mkDerivation rec {
>      for e in mllex mlyacc ; do
>        patchelf --set-interpreter ${dynamic_linker} $(pwd)/../${usr_prefix}/bin/$e
>      done
> +  '' + stdenv.lib.optionalString stdenv.isDarwin ''
> +    # Patch libgmp linking

I don't see any references to `/opt/local` I assume this is because of the macports source
