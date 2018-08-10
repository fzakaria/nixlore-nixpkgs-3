From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: avoid a warning on Darwin
Date: Fri, 10 Aug 2018 16:43:31 +0000
Message-ID: <44875.rc209319664@nixpkgs.nixlore.dev>
In-Reply-To: <44875.rc209313109@nixpkgs.nixlore.dev>
References: <44875@nixpkgs.nixlore.dev> <44875.rc209313109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44875#discussion_r209319664
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdbm/default.nix b/pkgs/development/libraries/gdbm/default.nix
> @@ -2,6 +2,8 @@
>  
>  stdenv.mkDerivation rec {
>    name = "gdbm-1.17";
> +  # FIXME: remove on update to > 1.17
> +  NIX_CFLAGS_COMPILE = if stdenv.isDarwin then "-Wno-error=return-type" else null;

Oh, right, I was thinking of build vs. host and didn't realize that the compiler vendor is more likely to be the significant difference.
