From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Libprefixed to multioutput/heimdal
Date: Thu, 21 Jun 2018 07:32:23 +0000
Message-ID: <42295.rc197035516@nixpkgs.nixlore.dev>
In-Reply-To: <42295.rc196981363@nixpkgs.nixlore.dev>
References: <42295@nixpkgs.nixlore.dev> <42295.rc196981363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42295#discussion_r197035516
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -21,53 +16,48 @@ stdenv.mkDerivation rec {
> [...]
> -    (cd tools; make -j $NIX_BUILD_CORES install)
> -    (cd include/hcrypto; make -j $NIX_BUILD_CORES install)
> -    (cd lib/hcrypto; make -j $NIX_BUILD_CORES install)
> -    rm -rf $out/{libexec,sbin,share}
> -    find $out/bin -type f | grep -v 'krb5-config' | xargs rm
> +  preConfigure = ''
> +    configureFlagsArray+=(
> +      "--bindir=$out/bin" # Put binaries to $out, then move them to $bin,

@dezgeg  well, I found source libkrb5 have some inner macro processor, which able to expand `%{BINDIR}` so we have $out (aka lib) refer to $bin.

So we have 2 options:
  - patch out BINDIR and SBINDIR  tokens from macro
   - keep current solution (put all to $out and sort later in `postInstall`)
