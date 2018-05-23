From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: add darwin support
Date: Wed, 23 May 2018 18:04:58 +0000
Message-ID: <40990.rc190346278@nixpkgs.nixlore.dev>
In-Reply-To: <40990.patch.e413943ebad2@nixpkgs.nixlore.dev>
References: <40990@nixpkgs.nixlore.dev> <40990.patch.e413943ebad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40990#discussion_r190346278
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7637,7 +7637,10 @@ with pkgs;
>    bam = callPackage ../development/tools/build-managers/bam {};
>  
>    bazel_0_4 = callPackage ../development/tools/build-managers/bazel/0.4.nix { };
> -  bazel = callPackage ../development/tools/build-managers/bazel { };
> +  bazel = callPackage ../development/tools/build-managers/bazel {
> +    stdenv = if stdenv.isDarwin then clangStdenv else stdenv;

`stdenv` and `clangStdenv` are equivalent on darwin.
