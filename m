From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: cross compile support
Date: Mon, 25 Mar 2019 17:31:20 +0000
Message-ID: <58063.rc268765910@nixpkgs.nixlore.dev>
In-Reply-To: <58063.rc268053511@nixpkgs.nixlore.dev>
References: <58063@nixpkgs.nixlore.dev> <58063.rc268053511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58063#discussion_r268765910
X-GitHub-Login: illegalprime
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

updated!
