From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtools: fix build on darwin
Date: Tue, 04 Apr 2017 20:35:17 +0000
Message-ID: <24559.rc109770382@nixpkgs.nixlore.dev>
In-Reply-To: <24559.patch.9b1a70f1ac59@nixpkgs.nixlore.dev>
References: <24559@nixpkgs.nixlore.dev> <24559.patch.9b1a70f1ac59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24559#discussion_r109770382
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mtools/default.nix b/pkgs/tools/filesystems/mtools/default.nix
> @@ -8,6 +8,13 @@ stdenv.mkDerivation rec {
> [...]
> +  patches = stdenv.lib.optional stdenv.isDarwin ./UNUSED-darwin.patch;
> +
> +  # fails to find X on darwin
> +  configureFlags = stdenv.lib.optional stdenv.isDarwin "--without-x";
> +
>    doCheck = true;
>  
>    meta = {

You should update the `meta.platforms` to include darwin
