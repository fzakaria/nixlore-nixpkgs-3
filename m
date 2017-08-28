From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs improvements
Date: Mon, 28 Aug 2017 00:38:05 +0000
Message-ID: <28621.rc135426164@nixpkgs.nixlore.dev>
In-Reply-To: <28621.rc135423544@nixpkgs.nixlore.dev>
References: <28621@nixpkgs.nixlore.dev> <28621.rc135423544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28621#discussion_r135426164
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ipfs/default.nix b/pkgs/applications/networking/ipfs/default.nix
> @@ -1,26 +1,35 @@
> [...]
> +    sha256 = "03fvfr1ih0m12wpjvfavw67l03pnj3f7z33wjm8j9r4b700rc5qr";
>    };
>  
> +  buildInputs = [ makeWrapper ];
> +
> +  postFixup = ''
> +    wrapProgram $bin/bin/ipfs \
> +      --prefix PATH : ${fuse}/bin

It is not a good idea to run IPFS as root just because of the SUID problem.
Wouldn't it be better to use `security.wrappers` instead?

-> nixos/modules/security/wrappers/default.nix
