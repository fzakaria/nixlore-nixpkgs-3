From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildRustCrate: add heuristic to picking the right binary source files
Date: Sun, 09 Sep 2018 07:33:25 +0000
Message-ID: <46210.rc216149995@nixpkgs.nixlore.dev>
In-Reply-To: <46210.rc215943255@nixpkgs.nixlore.dev>
References: <46210@nixpkgs.nixlore.dev> <46210.rc215943255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46210#discussion_r216149995
X-GitHub-Login: andir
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

the `buildRustCrate` expression support spaces now up to the point where the stdenv builder doesn't handle them well. I could add an extra level of escaping but the benefit is doubtful.
