From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_netpbm:_10.82.01_=E2=86=92_10.89.1?=
Date: Tue, 25 Feb 2020 23:50:50 +0000
Message-ID: <81063.rc384197420@nixpkgs.nixlore.dev>
In-Reply-To: <81063.patch.b19ce7cfe90d@nixpkgs.nixlore.dev>
References: <81063@nixpkgs.nixlore.dev> <81063.patch.b19ce7cfe90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81063#discussion_r384197420
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/netpbm/update.sh b/pkgs/tools/graphics/netpbm/update.sh
> @@ -0,0 +1,40 @@
> [...]
> +nixFile=$(nix-instantiate --eval --strict -A "$attr.meta.position" | sed -re 's/^"(.*):[0-9]+"$/\1/')
> +if [[ ! -f "$nixFile" ]]; then
> +    die "Could not evaluate '$attr.meta.position' to locate the .nix file!"
> +fi
> +
> +# h remembers if we found the pattern; on the last line, if a pattern was previously found, we exit with 1
> +# https://stackoverflow.com/a/12145797/160386
> +sed -i "$nixFile" -re '/(\brev\b\s*=\s*)"'"$oldRev"'"/{ s||\1"'"$latestRev"'"|; h }; ${x; /./{x; q1}; x}' && die "Unable to update revision."

`${x; /./{x; q1}; x}` is ugly, I would prefer `${x; /./{x; t}; x; q1}` but that seems to swap holding space odd number of times.
