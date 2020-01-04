From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docbook-xsl: Fix reproducibility when building docs
Date: Sat, 04 Jan 2020 22:32:18 +0000
Message-ID: <76955.rc363058540@nixpkgs.nixlore.dev>
In-Reply-To: <76955.patch.743f76cf376b@nixpkgs.nixlore.dev>
References: <76955@nixpkgs.nixlore.dev> <76955.patch.743f76cf376b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76955#discussion_r363058540
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix b/pkgs/data/sgml+xml/stylesheets/xslt/docbook-xsl/default.nix
> @@ -22,6 +22,15 @@ let
> [...]
>  
> +        # Fix reproducibility by respecting generate.consistent.ids in indexes
> +        # https://github.com/docbook/xslt10-stylesheets/pull/88
> +        # https://sourceforge.net/p/docbook/bugs/1385/
> +        (fetchpatch {
> +          url = "https://github.com/docbook/xslt10-stylesheets/commit/07631601e6602bc49b8eac3aab9d2b35968d3e7a.patch";
> +          sha256 = "0igfhcr6hzcydqsnjsd181h5yl3drjnrwdmxcybr236m8255vkq3";
> +          stripLen = "1";

The stripLen is here because the main directory in the tarball is the xsl directory (renamed).
