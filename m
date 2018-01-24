From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: fix glibc build
Date: Wed, 24 Jan 2018 14:49:10 +0000
Message-ID: <34205.rc163567993@nixpkgs.nixlore.dev>
In-Reply-To: <34205.patch.563e39f59505@nixpkgs.nixlore.dev>
References: <34205@nixpkgs.nixlore.dev> <34205.patch.563e39f59505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34205#discussion_r163567993
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -101,6 +101,10 @@ stdenv.mkDerivation {
>      # Useful debugging parameter
>      # export VERBOSE=1
>    ''
> +  + optionalString (stdenv ? glibc) ''
> +    # Disable test for glibc-2.26

Nitpick: it's patched glibc-2.25.
