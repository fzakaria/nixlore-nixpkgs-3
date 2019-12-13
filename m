From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: compress make-ext4-fs with zstd
Date: Fri, 13 Dec 2019 22:11:12 +0000
Message-ID: <75592.rc357852970@nixpkgs.nixlore.dev>
In-Reply-To: <75592.patch.70c5a7806256@nixpkgs.nixlore.dev>
References: <75592@nixpkgs.nixlore.dev> <75592.patch.70c5a7806256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75592#discussion_r357852970
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
> @@ -21,17 +22,22 @@ let
> [...]
> +  nativeBuildInputs = [ bzip2 e2fsprogs.bin libfaketime perl lkl ];
>  
>    buildCommand =
>      ''
> +      # foo.img.bz2
> +      local name="${name}"
> +      # foo.img
> +      local img="''${name%.*}"

The name of the temp image is not important at all. We could just as well call it `tmp.img` outright during the full build. There is no need to make it generic from the name of the derivation. `$out` is already doing all of the actually important naming for us :).
