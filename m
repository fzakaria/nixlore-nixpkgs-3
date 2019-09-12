From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: fix cross-compilation to aarch64-unknown-linux-musl
Date: Thu, 12 Sep 2019 09:01:03 +0000
Message-ID: <66617.rc323630663@nixpkgs.nixlore.dev>
In-Reply-To: <66617.rc323544255@nixpkgs.nixlore.dev>
References: <66617@nixpkgs.nixlore.dev> <66617.rc323544255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66617#discussion_r323630663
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
> +    # https://github.com/rust-lang/rust/issues/46651#issuecomment-433611633

Done!
