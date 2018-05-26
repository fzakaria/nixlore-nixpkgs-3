From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aescrypt: fix darwin build
Date: Sat, 26 May 2018 20:24:42 +0000
Message-ID: <41111.rc191057831@nixpkgs.nixlore.dev>
In-Reply-To: <41111.patch.03872eb10782@nixpkgs.nixlore.dev>
References: <41111@nixpkgs.nixlore.dev> <41111.patch.03872eb10782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41111#discussion_r191057831
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/aescrypt/default.nix b/pkgs/tools/misc/aescrypt/default.nix
> @@ -9,6 +9,12 @@ stdenv.mkDerivation rec {
>      sha256 = "1a1rs7xmbxh355qg3v02rln3gshvy3j6wkx4g9ir72l22mp6zkc7";
>    };
>  
> +  makeFlags = [ "CC=cc" ];

This shouldn't be necessary if the makefile is patched.
