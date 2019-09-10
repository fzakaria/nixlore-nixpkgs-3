From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] Vacation PR: multi-paged, styled, searchable docs with wrapper tooling and epubs for NixOS and Nixpkgs
Date: Tue, 10 Sep 2019 00:51:38 +0000
Message-ID: <68020.rc322512341@nixpkgs.nixlore.dev>
In-Reply-To: <68020.patch.a154cf6c3217@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev> <68020.patch.a154cf6c3217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020#discussion_r322512341
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
> @@ -0,0 +1,170 @@
> [...]
> +      --output "$scratch/epub/" \
> +      ./generated/epub.xsl \
> +      ${combined-file-name}
> +
> +    cp ./generated/web/style.css "$scratch/epub/OEBPS/style.css"
> +    cp ${doclib.epub-overrides} "$scratch/epub/OEBPS/override.css"
> +    mkdir -p "$scratch/epub/OEBPS/images/callouts/"
> +    cp ${docbook_xsl_ns}/xml/xsl/docbook/images/callouts/*.svg "$scratch/epub/OEBPS/images/callouts/"

```suggestion
    cp ${docbook-xsl-ns}/xml/xsl/docbook/images/callouts/*.svg "$scratch/epub/OEBPS/images/callouts/"
```
