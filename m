From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopass: fix build on darwin
Date: Wed, 07 Aug 2019 03:27:50 +0000
Message-ID: <66244.rc311355884@nixpkgs.nixlore.dev>
In-Reply-To: <66244.patch.d6ce9977939e@nixpkgs.nixlore.dev>
References: <66244@nixpkgs.nixlore.dev> <66244.patch.d6ce9977939e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66244#discussion_r311355884
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gopass/default.nix b/pkgs/tools/security/gopass/default.nix
> @@ -15,7 +15,11 @@ buildGoPackage rec {
>      sha256 = "0v3sx9hb03bdn4rvsv2r0jzif6p1rx47hrkpsbnwva31k396mck2";
>    };
>  
> -  wrapperPath = with stdenv.lib; makeBinPath ([
> +  wrapperPath = with stdenv.lib; makeBinPath (if stdenv.hostPlatform.isDarwin then [

Why not?
```
wrapperPath = stdenv.lib.makeBinPath [ 
   git
   gnupg
   xclip
] ++ stdenv.lib.optional stdenv.isLinux wl-clipboard;
```
