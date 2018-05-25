From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Fri, 25 May 2018 18:54:21 +0000
Message-ID: <41009.rc190982028@nixpkgs.nixlore.dev>
In-Reply-To: <41009.rc190848179@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev> <41009.rc190848179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#discussion_r190982028
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper.nix b/pkgs/development/r-modules/wrapper.nix
> @@ -1,7 +1,7 @@
>  { stdenv, R, makeWrapper, recommendedPackages, packages }:
>  
> -stdenv.mkDerivation {
> -  name = R.name + "-wrapper";
> +stdenv.lib.appendToName "wrapper" (stdenv.mkDerivation {

Ah, you are right. That is the difference, indeed. :-)

As it happens, I actually don't want that change. I want the package name to be `R` and the version to be `3.5.0-wrapper`. I don't want the package to be called `R-wrapper`.
