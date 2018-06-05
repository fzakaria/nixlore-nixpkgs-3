From: "lo1tuma" <lo1tuma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: support darwin
Date: Tue, 05 Jun 2018 22:05:40 +0000
Message-ID: <41503.rc193237382@nixpkgs.nixlore.dev>
In-Reply-To: <41503.rc193236824@nixpkgs.nixlore.dev>
References: <41503@nixpkgs.nixlore.dev> <41503.rc193236824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41503#discussion_r193237382
X-GitHub-Login: lo1tuma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat/default.nix b/pkgs/tools/misc/bat/default.nix
> @@ -15,11 +15,15 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [ cmake pkgconfig zlib ];
>  
> +  buildInputs = [] ++ stdenv.lib.optionals stdenv.isDarwin [
> +    libiconv darwin.apple_sdk.frameworks.Security

Sure, will do.
FWIW: this was inspired by [`exa`](https://github.com/NixOS/nixpkgs/blob/c958516cb3e8b68433097c15f49eedcac781b93d/pkgs/tools/misc/exa/default.nix#L23) which also only includes `libiconv` conditionally.
