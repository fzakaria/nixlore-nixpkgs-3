From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rust-analyzer: init at unstable-2020-03-09
Date: Wed, 08 Apr 2020 14:12:58 +0000
Message-ID: <77752.rc405556690@nixpkgs.nixlore.dev>
In-Reply-To: <77752.patch.8318c36a4b1d@nixpkgs.nixlore.dev>
References: <77752@nixpkgs.nixlore.dev> <77752.patch.8318c36a4b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77752#discussion_r405556690
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/update.sh b/pkgs/development/tools/rust/rust-analyzer/update.sh
> @@ -0,0 +1,71 @@
> [...]
> +    echo "vscode $cur_vscode_ver is incompatible with the extension requiring ^$req_vscode_ver"
> +    exit 1
> +fi
> +
> +echo "Prebuilding nix"
> +cargo_sha256=$({
> +    ! nix-build "$nixpkgs" -A rust-analyzer-unwrapped --no-out-link 2>&1
> +} | tee /dev/stderr | sed -nE 's/\s*got:\s*sha256:(\w+)/\1/p' | head -n1)

You can also use [nix-prefetch](https://github.com/msteen/nix-prefetch). This is how it can be used with rust: https://github.com/Mic92/nix-update/blob/master/nix_update/update.py#L53
