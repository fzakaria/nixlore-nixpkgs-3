From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildRustCrate: add heuristic to picking the right binary source files
Date: Fri, 07 Sep 2018 12:32:54 +0000
Message-ID: <46210.rc215943255@nixpkgs.nixlore.dev>
In-Reply-To: <46210.patch.137181506065@nixpkgs.nixlore.dev>
References: <46210@nixpkgs.nixlore.dev> <46210.patch.137181506065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46210#discussion_r215943255
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate.nix b/pkgs/build-support/rust/build-rust-crate.nix
> @@ -282,14 +282,48 @@ let makeDeps = dependencies:
> [...]
> +          done
> +
> +          if [[ -z "$BIN_PATH" ]]; then
> +            echo "failed to find file for binary target: $BIN_NAME" >&2
> +            exit 1
> +          fi
> +        fi
> +        build_bin $BIN_NAME $BIN_PATH

Can these variables contain spaces?
