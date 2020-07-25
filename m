From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't replace /etc in fhs-userenv
Date: Sat, 25 Jul 2020 06:26:35 +0000
Message-ID: <80457.rc460372260@nixpkgs.nixlore.dev>
In-Reply-To: <80457.patch.05648d9e9bc3@nixpkgs.nixlore.dev>
References: <80457@nixpkgs.nixlore.dev> <80457.patch.05648d9e9bc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80457#discussion_r460372260
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/env.nix b/pkgs/build-support/build-fhs-userenv/env.nix
> @@ -68,60 +68,10 @@ let
>      ${profile}
>    '';
>  
> -  # Compose /etc for the chroot environment
> -  etcPkg = stdenv.mkDerivation {

The only reason I can think of is to provide `/etc/ld.so.conf` but this is not provided here either.
