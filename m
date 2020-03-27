From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/azure: improve azure module, add new maintainer scripts/examples/demo
Date: Fri, 27 Mar 2020 20:00:28 +0000
Message-ID: <78827.rc399508947@nixpkgs.nixlore.dev>
In-Reply-To: <78827.rc399395971@nixpkgs.nixlore.dev>
References: <78827@nixpkgs.nixlore.dev> <78827.rc399395971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78827#discussion_r399508947
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/azure-new/upload-image.sh b/nixos/maintainers/scripts/azure-new/upload-image.sh
> @@ -0,0 +1,55 @@
> [...]
> +
> +attr="${1:-"azbasic"}"
> +
> +nix-build ./examples/basic/image.nix --out-link "azure"
> +
> +group="nixos-images"
> +location="westus2"
> +img_name="azure-image-todo-makethisbetter" # TODO: clean this up

Going to go with "nixos-image". This name only has meaning in the context of Azure, so it seems redundant.
