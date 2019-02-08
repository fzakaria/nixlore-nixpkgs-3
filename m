From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nixos manual: error out on missing IDs
Date: Fri, 08 Feb 2019 10:43:20 +0000
Message-ID: <55436.rc255025900@nixpkgs.nixlore.dev>
In-Reply-To: <55436.patch.a65974c604d6@nixpkgs.nixlore.dev>
References: <55436@nixpkgs.nixlore.dev> <55436.patch.a65974c604d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55436#discussion_r255025900
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
> @@ -268,7 +268,10 @@ in rec {
>          --stringparam id.warnings "1" \
>          --nonet --output $dst/ \
>          ${docbook_xsl_ns}/xml/xsl/docbook/xhtml/chunktoc.xsl \
> -        ${manual-combined}/manual-combined.xml
> +        ${manual-combined}/manual-combined.xml \
> +        |& tee xsltproc.out
> +      grep "^ID recommended on" xsltproc.out &>/dev/null && echo "error: some IDs are missing" && false

Does this also print what IDs are missing?
