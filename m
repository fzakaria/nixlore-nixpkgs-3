From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildRustCrate: add heuristic to picking the right binary source files
Date: Fri, 07 Sep 2018 15:11:22 +0000
Message-ID: <46210.rc215992252@nixpkgs.nixlore.dev>
In-Reply-To: <46210.rc215943255@nixpkgs.nixlore.dev>
References: <46210@nixpkgs.nixlore.dev> <46210.rc215943255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46210#discussion_r215992252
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

if they do I would guess the system build to fail in random places... I should add quotes there anyway I guess..
