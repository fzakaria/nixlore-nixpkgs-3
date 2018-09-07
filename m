From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildRustCrate: add heuristic to picking the right binary source files
Date: Fri, 07 Sep 2018 12:32:18 +0000
Message-ID: <46210.rc215943123@nixpkgs.nixlore.dev>
In-Reply-To: <46210.patch.137181506065@nixpkgs.nixlore.dev>
References: <46210@nixpkgs.nixlore.dev> <46210.patch.137181506065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46210#discussion_r215943123
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate.nix b/pkgs/build-support/rust/build-rust-crate.nix
> @@ -282,14 +282,48 @@ let makeDeps = dependencies:
> [...]
> +
> +        if [[ -z "$BIN_PATH" ]]; then
> +          # heuristic to "guess" the correct source file as found in cargo:
> +          # https://github.com/rust-lang/cargo/blob/90fc9f620190d5fa3c80b0c8c65a1e1361e6b8ae/src/cargo/util/toml/targets.rs#L308-L325
> +
> +          # the first two cases are the "new" default IIRC
> +          BIN_NAME_=$(echo $BIN_NAME | sed -e 's/_/-/g')
> +          FILES="src/bin/$BIN_NAME_.rs src/bin/$BIN_NAME_/main.rs src/bin/main.rs src/main.rs"

Should this be an array instead?
