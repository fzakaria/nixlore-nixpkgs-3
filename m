From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Fri, 25 May 2018 10:23:11 +0000
Message-ID: <41009.rc190852435@nixpkgs.nixlore.dev>
In-Reply-To: <41009.rc190848179@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev> <41009.rc190848179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#discussion_r190852435
X-GitHub-Login: dezgeg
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

I agree, if they are functionally equivalent I like the old version more given that it avoids one level of parenthesis nesting.
