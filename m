From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bcachefs-tools: 1.39.7 -> 1.40.2
Date: Tue, 15 Dec 2026 22:20:41 +0000
Message-ID: <601905.rc4937730848@nixpkgs.nixlore.dev>
In-Reply-To: <601905.rc4937105096@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev> <601905.rc4937105096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#discussion_r4937730848
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215222041.nWjtbzPQp5o3yW67toEdjc6kgDqT389cSdvHoNsZrBU@z>

> diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
> @@ -87,7 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    env = {
>      CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
> -    "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_LINKER" = "${stdenv.cc.targetPrefix}cc";

This should already be set by cargoSetupHook: https://github.com/NixOS/nixpkgs/blob/87846102f226043fb543d7b6e3d7dba847da478f/pkgs/build-support/rust/hooks/default.nix#L88 (in the form of a `.cargo/config.toml` file instead of an environment variable).

I've tried to build `pkgsCross.aarch64-multiplatform.bcachefs-tools` and it succeded. I've made changes to this PR since then. I'm going to try it again.

Note: A few hours ago, Kent Overstreet said that 1.40.2 is going to release soon, maybe today. If it releases, I'll update this PR.
