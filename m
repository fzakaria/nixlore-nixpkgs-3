From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix cross-compilation to aarch64-unknown-linux-musl
Date: Fri, 16 Aug 2019 11:21:23 +0000
Message-ID: <66617.rc314680146@nixpkgs.nixlore.dev>
In-Reply-To: <66617.rc313895112@nixpkgs.nixlore.dev>
References: <66617@nixpkgs.nixlore.dev> <66617.rc313895112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66617#discussion_r314680146
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -86,6 +86,10 @@ in stdenv.mkDerivation (args // {
>      ${stdenv.lib.optionalString (stdenv.buildPlatform.config != stdenv.hostPlatform.config) ''
>      [target."${stdenv.hostPlatform.config}"]
>      "linker" = "${ccForHost}"
> +    ${stdenv.lib.optionalString (stdenv.hostPlatform.config == "aarch64-unknown-linux-musl") ''

I assumed that's the case, but at the very least I'm absolutely sure that cross-compiled `x86_64-unknown-linux-musl` executables work without this change. It seems that these symbols are used by LLVM for floating point arithmetic on AArch64 only.
