From: "Kaali" <Kaali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rpm: Add Darwin support
Date: Wed, 21 Feb 2018 05:33:48 +0000
Message-ID: <35142.rc169538636@nixpkgs.nixlore.dev>
In-Reply-To: <35142.rc169400778@nixpkgs.nixlore.dev>
References: <35142@nixpkgs.nixlore.dev> <35142.rc169400778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35142#discussion_r169538636
X-GitHub-Login: Kaali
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

Thanks. Didn't notice that when grepping around.
