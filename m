From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for macos
Date: Fri, 07 Apr 2017 10:14:56 +0000
Message-ID: <24700.rc110358884@nixpkgs.nixlore.dev>
In-Reply-To: <24700.rc110336175@nixpkgs.nixlore.dev>
References: <24700@nixpkgs.nixlore.dev> <24700.rc110336175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24700#discussion_r110358884
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/2.14.nix b/pkgs/development/libraries/webkitgtk/2.14.nix
> @@ -37,24 +61,40 @@ stdenv.mkDerivation rec {
>    cmakeFlags = [
>    "-DPORT=GTK"
>    "-DUSE_LIBHYPHEN=0"
> -  "-DENABLE_GLES2=ON"
> -  ];
> +  ] ++ (if stdenv.isDarwin then [

Might be an exception here, because of the `else` branch. What would be the other platform? (!stdenv.isDarwin)?
