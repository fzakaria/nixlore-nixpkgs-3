From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-upfetch: init at 0.1.0
Date: Sat, 04 Jan 2020 16:31:23 +0000
Message-ID: <56311.rc363043527@nixpkgs.nixlore.dev>
In-Reply-To: <56311.patch.b70731200590@nixpkgs.nixlore.dev>
References: <56311@nixpkgs.nixlore.dev> <56311.patch.b70731200590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56311#discussion_r363043527
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-upfetch/default.nix b/pkgs/tools/package-management/nix-upfetch/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +, asciidoc, docbook_xml_dtd_45, docbook_xsl, libxml2, libxslt
> +, libredirect, coreutils, gawk, gnugrep, gnused, jq, nix, nix-prefetch }:
> +
> +with stdenv.lib;
> +
> +let
> +  nix-update-fetch = rustPlatform.buildRustPackage rec {
> +    name = "${pname}-${version}";

```suggestion
```
