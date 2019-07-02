From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 02 Jul 2019 08:53:59 +0000
Message-ID: <61312.rc299373163@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.fe0bfb3fec22@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.fe0bfb3fec22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r299373163
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/tsm-client/default.nix b/pkgs/tools/backup/tsm-client/default.nix
> @@ -0,0 +1,169 @@
> [...]
> +      do
> +        target=$(readlink "$link")
> +        if [ "$(cut -b -6 <<< "$target")" != "../../" ]
> +        then
> +          echo "cannot fix this symlink: $link -> $target"
> +          exit 1
> +        fi
> +        ln --symbolic --force --no-target-directory "$out/$(cut -b 7- <<< "$target")" "$link"

This will not work if `$link` is a directory. Just to make sure...
