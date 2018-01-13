From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kernel: fix cross compilation
Date: Sat, 13 Jan 2018 01:39:19 +0000
Message-ID: <33813.rc161359217@nixpkgs.nixlore.dev>
In-Reply-To: <33813.patch.7bb3a044be38@nixpkgs.nixlore.dev>
References: <33813@nixpkgs.nixlore.dev> <33813.patch.7bb3a044be38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33813#discussion_r161359217
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/perf.nix b/pkgs/os-specific/linux/kernel/perf.nix
> @@ -23,8 +23,8 @@ stdenv.mkDerivation {
>    # perf refers both to newt and slang
>    # binutils is required for libbfd.
>    nativeBuildInputs = [ asciidoc xmlto docbook_xsl docbook_xml_dtd_45 libxslt
> -      flex bison libiberty libaudit makeWrapper pkgconfig ];
> -  buildInputs = [ elfutils python perl newt slang libunwind binutils zlib ] ++
> +      flex bison libiberty libaudit makeWrapper pkgconfig python perl ];
> +  buildInputs = [ elfutils newt slang libunwind binutils zlib ] ++

I'm not sure if these dependencies are all correct.
