From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Fix corrupted .rlib files caused by stripping on Darwin
Date: Wed, 24 Jan 2018 22:25:33 +0000
Message-ID: <34227.rc163698107@nixpkgs.nixlore.dev>
In-Reply-To: <34227.patch.7857399288e9@nixpkgs.nixlore.dev>
References: <34227@nixpkgs.nixlore.dev> <34227.patch.7857399288e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34227#discussion_r163698107
X-GitHub-Login: LnL7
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

How about `stripDebugList = stdenv.lib.optional stdenv.isDarwin "bin";` instead of disabling it entirely.
