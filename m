From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix cross-compilation to aarch64-unknown-linux-musl
Date: Fri, 16 Aug 2019 06:05:52 +0000
Message-ID: <66617.rc314592745@nixpkgs.nixlore.dev>
In-Reply-To: <66617.rc313895112@nixpkgs.nixlore.dev>
References: <66617@nixpkgs.nixlore.dev> <66617.rc313895112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66617#discussion_r314592745
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -86,6 +86,10 @@ in stdenv.mkDerivation (args // {
>      ${stdenv.lib.optionalString (stdenv.buildPlatform.config != stdenv.hostPlatform.config) ''
>      [target."${stdenv.hostPlatform.config}"]
>      "linker" = "${ccForHost}"
> +    ${stdenv.lib.optionalString (stdenv.hostPlatform.config == "aarch64-unknown-linux-musl") ''

Are you sure? I cannot find it:
```
$ nm -gC $(nix-build --no-out-link '<nixpkgs>' -A musl)/lib/libc.so | grep __addtf3
```
I ask since I also cannot find a definition in the musl source repository.
