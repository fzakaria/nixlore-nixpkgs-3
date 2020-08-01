From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't replace /etc in fhs-userenv
Date: Sat, 01 Aug 2020 07:04:21 +0000
Message-ID: <80457.rc463932618@nixpkgs.nixlore.dev>
In-Reply-To: <80457.rc460372260@nixpkgs.nixlore.dev>
References: <80457@nixpkgs.nixlore.dev> <80457.rc460372260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80457#discussion_r463932618
X-GitHub-Login: vcunat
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

My guess of the intention: link as little as possible, thus reducing impurity brought from the host OS.  EDIT: say, why should config of most OS services be visible in there?
