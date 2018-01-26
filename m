From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Fix corrupted .rlib files caused by stripping on Darwin
Date: Fri, 26 Jan 2018 00:40:46 +0000
Message-ID: <34227.rc164009567@nixpkgs.nixlore.dev>
In-Reply-To: <34227.rc163698107@nixpkgs.nixlore.dev>
References: <34227@nixpkgs.nixlore.dev> <34227.rc163698107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34227#discussion_r164009567
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -37,6 +37,9 @@ stdenv.mkDerivation {
>    # The build will fail at the very end on AArch64 without this.
>    dontUpdateAutotoolsGnuConfigScripts = if stdenv.isAarch64 then true else null;
>  
> +  # Running the default `strip -S` command corrupts the .rlib files.
> +  dontStrip = if stdenv.isDarwin then true else null;

The change you suggested (restricting to only "bin" on Darwin) seems like the simplest way to fix this problem. Should we merge that to fix rust now, and then later see about adding exclusion to stdenv?
