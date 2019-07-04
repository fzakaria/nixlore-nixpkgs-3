From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Thu, 04 Jul 2019 15:18:03 +0000
Message-ID: <61312.rc300441214@nixpkgs.nixlore.dev>
In-Reply-To: <61312.rc299373163@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.rc299373163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r300441214
X-GitHub-Login: Yarny0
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

Correct, but it wouldn't go unnoticed as `readlink` would complain.
