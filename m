From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rpm: Add Darwin support
Date: Tue, 20 Feb 2018 19:17:00 +0000
Message-ID: <35142.rc169428910@nixpkgs.nixlore.dev>
In-Reply-To: <35142.rc169400778@nixpkgs.nixlore.dev>
References: <35142@nixpkgs.nixlore.dev> <35142.rc169400778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35142#discussion_r169428910
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nss/default.nix b/pkgs/development/libraries/nss/default.nix
> @@ -33,6 +33,10 @@ in stdenv.mkDerivation rec {
>  
>    patchFlags = "-p0";
>  
> +  postPatch = stdenv.lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace nss/coreconf/Darwin.mk --replace '@executable_path/$(notdir $@)' "$out/lib/\$(notdir \$@)"

ah, in that case take a look at [`fixDarwinDylibNames`](https://search.nix.gsc.io/?q=fixDarwinDylibNames&i=nope&files=&repos=), that should handle the fixup for you. (the second part)
