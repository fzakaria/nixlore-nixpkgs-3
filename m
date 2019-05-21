From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmap: fix build with new Darwin stdenv
Date: Tue, 21 May 2019 00:44:29 +0000
Message-ID: <61733.rc285815547@nixpkgs.nixlore.dev>
In-Reply-To: <61733.patch.652045176c7b@nixpkgs.nixlore.dev>
References: <61733@nixpkgs.nixlore.dev> <61733.patch.652045176c7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61733#discussion_r285815547
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nmap/default.nix b/pkgs/tools/security/nmap/default.nix
> @@ -27,7 +27,14 @@ in stdenv.mkDerivation rec {
>      sha256 = "063fg8adx23l4irrh5kn57hsmi1xvjkar4vm4k6g94ppan4hcyw4";
>    };
>  
> -  patches = ./zenmap.patch;
> +  patches = [ ./zenmap.patch ]
> +    ++ optional stdenv.cc.isClang (

very minorly, [use `optionals` here](https://discourse.nixos.org/t/type-safety-in-nix/2871)
