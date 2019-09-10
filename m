From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] Vacation PR: multi-paged, styled, searchable docs with wrapper tooling and epubs for NixOS and Nixpkgs
Date: Tue, 10 Sep 2019 00:51:49 +0000
Message-ID: <68020.rc322512370@nixpkgs.nixlore.dev>
In-Reply-To: <68020.patch.c4c5176095ba@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev> <68020.patch.c4c5176095ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020#discussion_r322512370
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-doc-tools/lib.nix b/pkgs/tools/misc/nix-doc-tools/lib.nix
> @@ -0,0 +1,112 @@
> [...]
> +  epub-overrides = ./overrides.css;
> +
> +  epub-xsl = writeText "epub.xsl" ''
> +    <?xml version='1.0'?>
> +    <xsl:stylesheet
> +      xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
> +      version="1.0">
> +      <xsl:import href="${docbook_xsl_ns}/xml/xsl/docbook/epub/docbook.xsl" />

```suggestion
      <xsl:import href="${docbook-xsl-ns}/xml/xsl/docbook/epub/docbook.xsl" />
```
