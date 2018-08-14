From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: allow patches to fix Cargo.lock
Date: Tue, 14 Aug 2018 08:26:37 +0000
Message-ID: <44981.rc209866807@nixpkgs.nixlore.dev>
In-Reply-To: <44981.patch.af960e5df945@nixpkgs.nixlore.dev>
References: <44981@nixpkgs.nixlore.dev> <44981.patch.af960e5df945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44981#discussion_r209866807
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -59,6 +59,10 @@ all crate sources of this package. Currently it is obtained by inserting a
>  fake checksum into the expression and building the package once. The correct
>  checksum can be then take from the failed build.
>  
> +When there is an error in the `Cargo.lock` provided by upstream, it is possible
> +to use `cargoPatches` to fix this up. All patches added in `cargoPatches` will
> +also be prepended to the patches in `patches` for build-time.

at build-time
