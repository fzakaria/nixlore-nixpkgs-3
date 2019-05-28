From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genymotion: refactor src from requireFile to fetchurl
Date: Tue, 28 May 2019 20:13:03 +0000
Message-ID: <62109.rc288282149@nixpkgs.nixlore.dev>
In-Reply-To: <62109.rc288280949@nixpkgs.nixlore.dev>
References: <62109@nixpkgs.nixlore.dev> <62109.rc288280949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62109#discussion_r288282149
X-GitHub-Login: alex-ameen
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
> +    url = "https://dl.genymotion.com/releases/genymotion-${version}/genymotion-${version}-linux_x64.bin";

The file is "unfree" so I thought it was necessary to have the user download it manually. If this is not the case I am happy to swap that out for `fetchurl`.

Edit: I just tested and pushed using `fetchurl`. If this is the preferred option let me know and I will squash again.
