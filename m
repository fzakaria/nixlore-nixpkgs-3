From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 03 Nov 2017 19:53:02 +0000
Message-ID: <31150.rc148879161@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc148834513@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc148834513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r148879161
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
> @@ -0,0 +1,270 @@
> [...]
> +        tr '\n' ' ' < target/link > target/link_
> +      fi
> +      EXTRA_BUILD=""
> +      BUILD_OUT_DIR=""
> +      export CARGO_PKG_NAME=${crateName}
> +      export CARGO_PKG_VERSION=${crateVersion}
> +      export CARGO_CFG_TARGET_ARCH=$(echo ${buildPlatform.system} | sed -e "s/\([^-]*\)-\([^-]*\)/\1/")
> +      export CARGO_CFG_TARGET_OS=$(echo ${buildPlatform.system} | sed -e "s/\([^-]*\)-\([^-]*\)/\2/")

Where is the documentation for this? If it doesn't exist, I'd like to add it somewhere.
