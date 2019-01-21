From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Mon, 21 Jan 2019 07:24:36 +0000
Message-ID: <48803.rc249343913@nixpkgs.nixlore.dev>
In-Reply-To: <48803.patch.8726f6a558ac@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev> <48803.patch.8726f6a558ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#discussion_r249343913
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -32,13 +32,15 @@ rec {
> [...]
>    makeStaticBinaries = stdenv: stdenv //
> -    { mkDerivation = args: stdenv.mkDerivation (args // {
> -        NIX_CFLAGS_LINK = "-static";
> +    { mkDerivation = args:
> +      if stdenv.hostPlatform.isDarwin
> +      then throw "Cannot build fully static binaries on Darwin/macOS"
> +      else stdenv.mkDerivation (args // {
> +        NIX_CFLAGS_LINK = toString (args.NIX_CFLAGS_LINK or "") + "-static";

@matthewbauer `"-static"` -> `" -static"`, right?
