From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Fri, 25 May 2018 19:13:05 +0000
Message-ID: <41009.rc190986422@nixpkgs.nixlore.dev>
In-Reply-To: <41009.rc190848179@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev> <41009.rc190848179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#discussion_r190986422
X-GitHub-Login: matthewbauer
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

Ok. Any opinions on the other 3? My assumption was that they were all mistakes, not realizing that the version is at the end of name.
