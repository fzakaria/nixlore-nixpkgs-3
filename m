From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add mill build tool
Date: Tue, 27 Nov 2018 14:03:48 +0000
Message-ID: <51110.rc236675085@nixpkgs.nixlore.dev>
In-Reply-To: <51110.rc236649687@nixpkgs.nixlore.dev>
References: <51110@nixpkgs.nixlore.dev> <51110.rc236649687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51110#discussion_r236675085
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/mill/default.nix b/pkgs/development/tools/build-managers/mill/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, lib, fetchurl, makeWrapper, jre, gnused }:
> + stdenv.mkDerivation rec {
> +  name = "mill-${version}";
> +  version = "0.3.5";
> +    src = fetchurl {

Thanks for all your feedback @alyssais ! 

Lihaoyi has prebuilt the Mill binary on this url:

* https://github.com/lihaoyi/mill/releases/download/0.3.5/0.3.5

I am not able to fetch that since it does not have the `.tar.gz` extension. 

I am not sure how easy it is to build this from source, since it is a build tool that is building itself. Would it be ok to keep the `fetchurl`. Are there any special requirements concerning using binaries like this in nixpkgs?

I've used sbt that is also a build tool in scala as my recipe:

https://github.com/scalavision/nixpkgs/blob/add-mill-build-tool/pkgs/development/tools/build-managers/sbt/default.nix
