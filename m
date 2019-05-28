From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genymotion: refactor src from requireFile to fetchurl
Date: Tue, 28 May 2019 01:20:47 +0000
Message-ID: <62109.rc287902607@nixpkgs.nixlore.dev>
In-Reply-To: <62109.patch.4b46acd49882@nixpkgs.nixlore.dev>
References: <62109@nixpkgs.nixlore.dev> <62109.patch.4b46acd49882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62109#discussion_r287902607
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/genymotion/default.nix b/pkgs/development/mobile/genymotion/default.nix
> @@ -10,10 +10,10 @@ let
> [...]
>  in
>  stdenv.mkDerivation rec {
> -  name = "genymotion-${version}";
> +  pname = "genymotion";
>    version = "2.8.0";
>    src = requireFile {
> -    url = https://www.genymotion.com/download/;
> +    url = "https://dl.genymotion.com/release/genymotion-${version}/genymotion-${version}-linux_x64.bin";

It's "releases", not "release"
