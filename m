From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rpm: Add Darwin support
Date: Tue, 20 Feb 2018 17:42:06 +0000
Message-ID: <35142.rc169400778@nixpkgs.nixlore.dev>
In-Reply-To: <35142.patch.aacd3e526799@nixpkgs.nixlore.dev>
References: <35142@nixpkgs.nixlore.dev> <35142.patch.aacd3e526799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35142#discussion_r169400778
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

does this work correctly if you need to fixup the install_name afterwards anyway?
