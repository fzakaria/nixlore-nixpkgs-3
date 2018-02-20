From: "Kaali" <Kaali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rpm: Add Darwin support
Date: Tue, 20 Feb 2018 19:09:28 +0000
Message-ID: <35142.rc169426649@nixpkgs.nixlore.dev>
In-Reply-To: <35142.rc169400778@nixpkgs.nixlore.dev>
References: <35142@nixpkgs.nixlore.dev> <35142.rc169400778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35142#discussion_r169426649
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

Yes. It fixes a part of the paths. I couldn’t fix them all in the build. So I ended up hacking the rest with install_name_tool.
