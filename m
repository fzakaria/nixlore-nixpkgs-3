From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] genymotion: 2.7.2 -> 2.8.0 and add menu item
Date: Mon, 28 Nov 2016 02:27:17 +0000
Message-ID: <20749.rc89709668@nixpkgs.nixlore.dev>
In-Reply-To: <20749.rc89707682@nixpkgs.nixlore.dev>
References: <20749@nixpkgs.nixlore.dev> <20749.rc89707682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20749#discussion_r89709668
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/genymotion/default.nix b/pkgs/development/mobile/genymotion/default.nix
> @@ -67,7 +75,7 @@ stdenv.mkDerivation rec {
>       '';
>      homepage = https://www.genymotion.com/;
>      license = stdenv.lib.licenses.unfree;
> -    platforms = stdenv.lib.platforms.linux;
> +    platforms = ["x86_64-linux"];

The 64-bit version is downloaded above:

    name = "genymotion-${version}-linux_x64.bin";
