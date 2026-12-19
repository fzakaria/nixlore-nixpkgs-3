From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bcachefs-tools: 1.39.7 -> 1.40.2
Date: Sat, 19 Dec 2026 17:57:41 +0000
Message-ID: <601905.rc4989171232@nixpkgs.nixlore.dev>
In-Reply-To: <601905.patch.d52a3722bb2d@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev> <601905.patch.d52a3722bb2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#discussion_r4989171232
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219175741.G9og0E_QD7bqUs_AB2ajo430AnwQzHRIsKs96tx-jFw@z>

> diff --git a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
> @@ -16,40 +16,27 @@ stdenv.mkDerivation {
> [...]
> -
>    enableParallelBuilding = true;
>  
>    makeFlags = kernelModuleMakeFlags ++ [
>      "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
>      "INSTALL_MOD_PATH=${placeholder "out"}"
>      "RUST_LIB_SRC=${rustPlatform.rustLibSrc}"
> +    "KRUSTFLAGS=--remap-path-prefix=${rustPlatform.rustLibSrc}/=/rust-lib-src/"

In make, when a variable is assigned twice on the command line, the last one wins.

So this overrides the KRUSTFLAGS above and drops the ${kernel.dev} -> /kernel/ remap added in https://github.com/NixOS/nixpkgs/pull/574375

Make this a `+=`.
