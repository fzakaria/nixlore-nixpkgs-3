From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genymotion: refactor src from requireFile to fetchurl
Date: Mon, 27 May 2019 06:40:25 +0000
Message-ID: <62109.rc287663124@nixpkgs.nixlore.dev>
In-Reply-To: <62109.patch.4b46acd49882@nixpkgs.nixlore.dev>
References: <62109@nixpkgs.nixlore.dev> <62109.patch.4b46acd49882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62109#discussion_r287663124
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/genymotion/default.nix b/pkgs/development/mobile/genymotion/default.nix
> @@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
>    name = "genymotion-${version}";
>    version = "2.8.0";
>    src = requireFile {
> -    url = https://www.genymotion.com/download/;
> +    url = https://dl.genymotion.com/releases/genymotion-2.8.0/genymotion-2.8.0-linux_x64.bin;

https://dl.genymotion.com/releases/genymotion-3.0.2/genymotion-3.0.2-linux_x64.bin looks valid too so you could replace the 2.8.0 with ${version}
