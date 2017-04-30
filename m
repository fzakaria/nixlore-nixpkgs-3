From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw: fix the install name id on darwin
Date: Sun, 30 Apr 2017 22:32:17 +0000
Message-ID: <25308.rc114085992@nixpkgs.nixlore.dev>
In-Reply-To: <25308.patch.de3c1f0dc936@nixpkgs.nixlore.dev>
References: <25308@nixpkgs.nixlore.dev> <25308.patch.de3c1f0dc936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25308#discussion_r114085992
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glfw/3.x.nix b/pkgs/development/libraries/glfw/3.x.nix
> @@ -23,7 +23,11 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = "-DBUILD_SHARED_LIBS=ON";
>  
> -  meta = with stdenv.lib; { 
> +  postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
> +    install_name_tool -id $out/lib/libglfw.3.2.dylib $out/lib/libglfw.3.2.dylib

You should be able to use the `fixDarwinDylibNames` setup hook for this.
