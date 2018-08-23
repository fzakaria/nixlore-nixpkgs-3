From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtcreator: enable on aarch64 and armv7
Date: Thu, 23 Aug 2018 18:08:17 +0000
Message-ID: <45312.rc212405699@nixpkgs.nixlore.dev>
In-Reply-To: <45312.patch.8af2786ef638@nixpkgs.nixlore.dev>
References: <45312@nixpkgs.nixlore.dev> <45312.patch.8af2786ef638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45312#discussion_r212405699
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ qmake makeWrapper ];
>  
> -  patches = optional (stdenv.isAarch64 || stdenv.isAarch32) ./0001-Fix-Allow-qt-creator-to-build-on-arm-aarch32-and-aar.patch;
> +  patches = optional stdenv.hostPlatform.isArm ./0001-Fix-Allow-qt-creator-to-build-on-arm-aarch32-and-aar.patch;

It looks like isArm is a synonym for isAarch32, so this doesn't apply the patch on aarch64 when it should.
