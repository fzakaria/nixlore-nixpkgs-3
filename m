From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch: 0.3.0 -> 0.3.1
Date: Thu, 16 Apr 2020 11:59:24 +0000
Message-ID: <85367.rc409499280@nixpkgs.nixlore.dev>
In-Reply-To: <85367.patch.5894f3990c51@nixpkgs.nixlore.dev>
References: <85367@nixpkgs.nixlore.dev> <85367.patch.5894f3990c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85367#discussion_r409499280
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-prefetch/default.nix b/pkgs/tools/package-management/nix-prefetch/default.nix
> @@ -1,67 +1,68 @@
> [...]
> -, asciidoc, docbook_xml_dtd_45, docbook_xsl, libxml2, libxslt
> -, coreutils, gawk, gnugrep, gnused, jq, nix }:
> +{ stdenv, lib, fetchFromGitHub, makeWrapper, asciidoc, docbook_xml_dtd_45, git
> +, docbook_xsl, libxml2, libxslt, coreutils, gawk, gnugrep, gnused, jq, nix
> +, installShellFiles }:
>  
> -stdenv.mkDerivation rec {
> +let binPath = lib.makeBinPath [ coreutils gawk git gnugrep gnused jq nix ];

Why not just use `stdenv.lib`? If you really prefer `lib`, I am fine with that, but then be consistent, i.e. also use `meta = with lib; {`.
