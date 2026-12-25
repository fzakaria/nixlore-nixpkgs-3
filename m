From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix vulkan build with prefetch shaderc deps
Date: Fri, 25 Dec 2026 19:21:45 +0000
Message-ID: <605331.rc5056737572@nixpkgs.nixlore.dev>
In-Reply-To: <605331.rc5022092246@nixpkgs.nixlore.dev>
References: <605331@nixpkgs.nixlore.dev> <605331.rc5022092246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605331#discussion_r5056737572
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225192145.7zl9tQ9ROmCNacUW0nt32F0Bg0ut_a9oKaH3FMzoJNY@z>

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

Or prefer `nix-hash --type sha256 --to-sri …`?
