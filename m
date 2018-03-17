From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] [WIP] mingw-w64 for haskell cross compilation with ghc.
Date: Sat, 17 Mar 2018 15:47:28 +0000
Message-ID: <37254.rc175261678@nixpkgs.nixlore.dev>
In-Reply-To: <37254.patch.7fd694acdd8a@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev> <37254.patch.7fd694acdd8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254#discussion_r175261678
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/cctools/port.nix b/pkgs/os-specific/darwin/cctools/port.nix
> @@ -12,7 +12,7 @@ let
>      "${targetPlatform.config}-";
>  in
>  
> -assert targetPlatform.isDarwin;
> +assert stdenv.isDarwin;

This could potentially also be the reason for the incorrect package set on darwin.
