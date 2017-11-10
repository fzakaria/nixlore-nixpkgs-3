From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdcv: 0.4.2 -> 0.5.2
Date: Fri, 10 Nov 2017 18:44:23 +0000
Message-ID: <31493.rc150309241@nixpkgs.nixlore.dev>
In-Reply-To: <31493.patch.46336b6961b7@nixpkgs.nixlore.dev>
References: <31493@nixpkgs.nixlore.dev> <31493.patch.46336b6961b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31493#discussion_r150309241
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sdcv/default.nix b/pkgs/applications/misc/sdcv/default.nix
> @@ -11,25 +13,21 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ pkgconfig ];
> +  nativeBuildInputs = [ cmake pkgconfig readline ];
>    buildInputs = [ glib gettext ];
>  
> -  preBuild = ''
> -    sed -i 's/guint32 page_size/size_t page_size/' src/lib/lib.cpp
> +  preInstall = ''
> +    touch locale

Just curious: why is this necessary?
