From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarf-fortress: Update themes, add themes update script
Date: Sun, 02 Feb 2020 22:38:58 +0000
Message-ID: <79121.rc373881436@nixpkgs.nixlore.dev>
In-Reply-To: <79121.rc373878401@nixpkgs.nixlore.dev>
References: <79121@nixpkgs.nixlore.dev> <79121.rc373878401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79121#discussion_r373881436
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/themes/update.sh b/pkgs/games/dwarf-fortress/themes/update.sh
> @@ -0,0 +1,8 @@
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i bash -p jq nix coreutils curl nix-prefetch-git
> +
> +curl "https://api.github.com/users/dfgraphics/repos" | jq -r '.[].name | ascii_downcase' | while read repo; do
> +    version="$(curl "https://api.github.com/repos/DFgraphics/${repo}/releases/latest" | jq -r .tag_name)"
> +    sha256="$(nix-prefetch-git "https://github.com/DFgraphics/${repo}" "${version}" | jq -r ".sha256")"
> +    echo "{}" | jq ".sha256=\"${sha256}\" | .name=\"${repo}\" | .version=\"${version}\""

I would say yes, however, it's generated output, so it might not matter so much.

However it's very typical for  fetches to looks like:
```
src = fetchurl {
   name = "...";
   url = "...";
   sha256 = "...";
};
```
