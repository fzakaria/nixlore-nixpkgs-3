From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipfs improvements
Date: Sun, 27 Aug 2017 23:05:22 +0000
Message-ID: <28621.rc135423665@nixpkgs.nixlore.dev>
In-Reply-To: <28621.rc135423544@nixpkgs.nixlore.dev>
References: <28621@nixpkgs.nixlore.dev> <28621.rc135423544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28621#discussion_r135423665
X-GitHub-Login: elitak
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

That's true, but it's still better than "fuse not found" that will always be printed without this. I'll add a note in the autoMount option description that mentions the need to run the service as root for it to work.
