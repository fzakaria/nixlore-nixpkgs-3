From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: Set target_os to "macos" on darwin
Date: Mon, 02 Jul 2018 15:05:43 +0000
Message-ID: <33137.rc199528457@nixpkgs.nixlore.dev>
In-Reply-To: <33137.patch.bdf031dd4f1d@nixpkgs.nixlore.dev>
References: <33137@nixpkgs.nixlore.dev> <33137.patch.bdf031dd4f1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33137#discussion_r199528457
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate.nix b/pkgs/build-support/rust/build-rust-crate.nix
> @@ -98,7 +98,7 @@ let makeDeps = dependencies:
>        export CARGO_PKG_AUTHORS="${authors}"
>  
>        export CARGO_CFG_TARGET_ARCH=${buildPlatform.parsed.cpu.name}
> -      export CARGO_CFG_TARGET_OS=${buildPlatform.parsed.kernel.name}
> +      export CARGO_CFG_TARGET_OS=${if buildPlatform.isDarwin then "macos" else buildPlatform.parsed.kernel.name}

@marsam Can you add a comment with a link to https://github.com/rust-lang-nursery/rust-forge/issues/101 which suggests that the target_os values are as-yet undocumented?
