From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Adding pkgsStatic: a fully static overlay
Date: Tue, 22 Jan 2019 03:17:29 +0000
Message-ID: <48803.rc249630067@nixpkgs.nixlore.dev>
In-Reply-To: <48803.rc249343913@nixpkgs.nixlore.dev>
References: <48803@nixpkgs.nixlore.dev> <48803.rc249343913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48803#discussion_r249630067
X-GitHub-Login: matthewbauer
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

Yeah probably. The original version left out the space so I just left it as is
