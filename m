From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix package metadata like version and homepage
Date: Wed, 06 Nov 2019 20:07:37 +0000
Message-ID: <72922.rc343302633@nixpkgs.nixlore.dev>
In-Reply-To: <72922.patch.61de71343f5f@nixpkgs.nixlore.dev>
References: <72922@nixpkgs.nixlore.dev> <72922.patch.61de71343f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72922#discussion_r343302633
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/venus/default.nix b/pkgs/tools/misc/venus/default.nix
> @@ -5,11 +5,12 @@ let
>  in
>  
>  stdenv.mkDerivation rec {
> -  name = "venus-${rev}";
> +  pname = "venus";
> +  version = "unstable-2011-02-18";
>  
>    src = fetchurl {

We can just use `fetchFromGitHub` which uses the tarball internally. Also https://github.com/rubys/venus/tarball/9de21094a8cf565bdfcf75688e121a5ad1f5397b is a tar.gz. GitHub does not support bzip tarballs afaik.
