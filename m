From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: compress make-ext4-fs with zstd
Date: Fri, 13 Dec 2019 22:07:48 +0000
Message-ID: <75592.rc357852065@nixpkgs.nixlore.dev>
In-Reply-To: <75592.patch.70c5a7806256@nixpkgs.nixlore.dev>
References: <75592@nixpkgs.nixlore.dev> <75592.patch.70c5a7806256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75592#discussion_r357852065
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
> @@ -21,17 +22,22 @@ let
> [...]
>  
> -  nativeBuildInputs = [e2fsprogs.bin libfaketime perl lkl];
> +  nativeBuildInputs = [ bzip2 e2fsprogs.bin libfaketime perl lkl ];
>  
>    buildCommand =
>      ''
> +      # foo.img.bz2
> +      local name="${name}"

Setting the `name` attribute already makes `name` available as an environment variable. Those lines can be removed.

I believe this also removes the need for `rec`.
