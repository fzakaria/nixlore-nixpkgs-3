From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve-connect: Init at 0.89
Date: Tue, 24 Jul 2018 14:42:02 +0000
Message-ID: <43976.rc204784169@nixpkgs.nixlore.dev>
In-Reply-To: <43976.patch.7ecc21b37e40@nixpkgs.nixlore.dev>
References: <43976@nixpkgs.nixlore.dev> <43976.patch.7ecc21b37e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43976#discussion_r204784169
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sieve-connect/default.nix b/pkgs/applications/networking/sieve-connect/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchurl, makeWrapper, perl, perlPackages }: stdenv.mkDerivation rec {
> +  name = "sieve-connect-${version}";
> +  version = "0.89";
> +
> +  src = fetchurl {

Please use `fetchFromGitHub` instead of `fetchurl` because it relies on the hash of the contents of the repository instead of the hash of a tarball, and it would allow us to fix all GitHub src fetchers, if GitHub changes something about how it works.
