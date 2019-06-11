From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: cross compile support
Date: Tue, 11 Jun 2019 02:49:35 +0000
Message-ID: <58063.rc292260307@nixpkgs.nixlore.dev>
In-Reply-To: <58063.rc268053511@nixpkgs.nixlore.dev>
References: <58063@nixpkgs.nixlore.dev> <58063.rc268053511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58063#discussion_r292260307
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nss/default.nix b/pkgs/development/libraries/nss/default.nix
> @@ -52,7 +56,15 @@ in stdenv.mkDerivation rec {
> [...]
> +  ] ++ stdenv.lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) (let
> +    cpu = stdenv.hostPlatform.parsed.cpu.name;
> +  in [
> +    "NATIVE_CC=${buildPackages.stdenv.cc}/bin/cc"
> +    "CROSS_COMPILE=1"
> +    "NSS_DISABLE_GTESTS=1" # don't want to build tests when cross-compiling
> +    "OS_TEST=${cpu}"
> +    "CPU_ARCH=${cpu}"

~~Wait was this done?~~ Oh as many were moved over as possible?
