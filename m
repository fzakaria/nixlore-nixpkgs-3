From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aescrypt: fix darwin build
Date: Sat, 26 May 2018 20:33:24 +0000
Message-ID: <41111.rc191057977@nixpkgs.nixlore.dev>
In-Reply-To: <41111.rc191057831@nixpkgs.nixlore.dev>
References: <41111@nixpkgs.nixlore.dev> <41111.rc191057831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41111#discussion_r191057977
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/aescrypt/default.nix b/pkgs/tools/misc/aescrypt/default.nix
> @@ -9,6 +9,12 @@ stdenv.mkDerivation rec {
>      sha256 = "1a1rs7xmbxh355qg3v02rln3gshvy3j6wkx4g9ir72l22mp6zkc7";
>    };
>  
> +  makeFlags = [ "CC=cc" ];

Looks like my patch isn't actually applying properly. I wonder why? The log from `nix-build` suggests that it's patching, which I'm running with `nix-build -E 'with (import <nixpkgs> {}); callPackage ~/code/open-source/nix-group/nixpkgs/pkgs/tools/misc/aescrypt/default.nix {}'`.
![image](https://user-images.githubusercontent.com/5614134/40579943-4948b638-60e9-11e8-931d-5fec0c988960.png)

I'll try loading it in nix-shell I suppose...
