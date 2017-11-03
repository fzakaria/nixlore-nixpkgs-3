From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 03 Nov 2017 19:59:37 +0000
Message-ID: <31150.rc148880416@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc148834513@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc148834513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r148880416
X-GitHub-Login: Mic92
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

I found out, while playing the `nix-repl`:
```console
$ nix-repl
Welcome to Nix version 1.11.15. Type :? for help.
nix-repl> :l <nixpkgs>
Added 7885 variables.
nix-repl> buildPlatform.parsed
{ _type = "system"; abi = { ... }; cpu = { ... }; kernel = { ... }; vendor = { ... }; }
nix-repl>buildPlatform.parsed.kernel
{ _type = "kernel"; execFormat = { ... }; families = { ... }; name = "linux"; }
```
I think this was merged recently for cross compiling. It comes from `lib/systems`.
