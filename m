From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: remove llvm_37
Date: Tue, 14 May 2019 21:12:35 +0000
Message-ID: <61508.rc284002680@nixpkgs.nixlore.dev>
In-Reply-To: <61508.patch.de1110d53560@nixpkgs.nixlore.dev>
References: <61508@nixpkgs.nixlore.dev> <61508.patch.de1110d53560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61508#discussion_r284002680
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7705,14 +7702,6 @@ in
> [...]
> -  llvmPackages_37 = callPackage ../development/compilers/llvm/3.7 ({
> -    inherit (stdenvAdapters) overrideCC;
> -    buildLlvmTools = buildPackages.llvmPackages_37.tools;
> -    targetLlvmLibraries = targetPackages.llvmPackages_37.libraries;
> -  } // stdenv.lib.optionalAttrs (stdenv.cc.isGNU && stdenv.hostPlatform.isi686) {
> -    stdenv = overrideCC stdenv buildPackages.gcc6;
> -  });
> -

A `throw` wouldn't hurt here either
