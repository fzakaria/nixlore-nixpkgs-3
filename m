From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] delly: init at 0.8.1
Date: Thu, 10 Oct 2019 02:44:09 +0000
Message-ID: <70871.rc333309537@nixpkgs.nixlore.dev>
In-Reply-To: <70871.patch.898c2c8d3139@nixpkgs.nixlore.dev>
References: <70871@nixpkgs.nixlore.dev> <70871.patch.898c2c8d3139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70871#discussion_r333309537
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/delly/default.nix b/pkgs/applications/science/biology/delly/default.nix
> @@ -0,0 +1,44 @@
> +{ stdenv, fetchgit, htslib, zlib, bzip2, lzma, ncurses, boost }:
> +
> +stdenv.mkDerivation rec {
> +
> +  name = "${pname}-${version}";

Remove this line, this is already done inside the `mkDerivation`.
