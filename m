From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] udisks slimming
Date: Thu, 21 Jun 2018 12:48:53 +0000
Message-ID: <42324.rc197119437@nixpkgs.nixlore.dev>
In-Reply-To: <42324.rc197116585@nixpkgs.nixlore.dev>
References: <42324@nixpkgs.nixlore.dev> <42324.rc197116585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42324#discussion_r197119437
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
> @@ -5,10 +5,10 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  outputs = [ "bin" "out" "dev" "doc" "man" ];
> +
>    src = fetchurl {
> -    # This URL changes in unpredictable ways, so it is not sensible
> -    # to put a version variable in there.
> -    url = "https://pcsclite.apdu.fr/files/pcsc-lite-1.8.23.tar.bz2";
> +    url = "https://pcsclite.apdu.fr/files/pcsc-lite-${version}.tar.bz2";

I will rebase it before merging, do not have enough free space for another build.
