From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Libprefixed to multioutput/heimdal
Date: Sun, 15 Jul 2018 23:29:27 +0000
Message-ID: <42295.rc202558362@nixpkgs.nixlore.dev>
In-Reply-To: <42295.rc196981363@nixpkgs.nixlore.dev>
References: <42295@nixpkgs.nixlore.dev> <42295.rc196981363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42295#discussion_r202558362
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

@dezgeg so do you have any idea which option is better? I'd like to have it merged sometimes ;)
