From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix vulkan build with prefetch shaderc deps
Date: Tue, 22 Dec 2026 18:35:57 +0000
Message-ID: <605331.rc5022092246@nixpkgs.nixlore.dev>
In-Reply-To: <605331.r6466229533@nixpkgs.nixlore.dev>
References: <605331@nixpkgs.nixlore.dev> <605331.r6466229533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605331#discussion_r5022092246
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222183557.AM0DIhwj8JknhFggrrmVlG9pARmH2upKftly_QOYBvI@z>

> diff --git a/pkgs/by-name/ll/llama-cpp/update.sh b/pkgs/by-name/ll/llama-cpp/update.sh
> @@ -37,3 +37,25 @@ cd "$(git rev-parse --show-toplevel)"
> [...]
> +
> +update_shaderc_dep() {
> +  local json_name="$1" nix_name="$2"
> +  local url rev hash
> +  url=$(jq -r --arg n "$json_name" '.[$n].url' <<<"$sources_json")
> +  rev=$(sed -E 's|.*/tar\.gz/||' <<<"$url")
> +  hash=$(nix-prefetch-url --unpack --type sha256 "$url" 2>/dev/null | tail -1)
> +  hash=$(nix hash convert --hash-algo sha256 --to sri "$hash")

nit: Assumes experimental features. Use `--extra-experimental-features nix-command`.
