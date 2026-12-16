From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bcachefs-tools: 1.39.7 -> 1.40.2
Date: Wed, 16 Dec 2026 00:27:56 +0000
Message-ID: <601905.rc4938987470@nixpkgs.nixlore.dev>
In-Reply-To: <601905.rc4937105096@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev> <601905.rc4937105096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#discussion_r4938987470
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
> @@ -87,7 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    env = {
>      CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
> -    "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_LINKER" = "${stdenv.cc.targetPrefix}cc";

I confirm `pkgsCross.aarch64-multiplatform.bcachefs-tools` builds.
