From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/81] Vacation PR: multi-paged, styled, searchable docs with wrapper tooling and epubs for NixOS and Nixpkgs
Date: Tue, 10 Sep 2019 01:03:02 +0000
Message-ID: <68020.rc322514330@nixpkgs.nixlore.dev>
In-Reply-To: <68020.patch.59e7b146cc19@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev> <68020.patch.59e7b146cc19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020#discussion_r322514330
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nix-doc-tools/search.js b/pkgs/tools/misc/nix-doc-tools/search.js
> @@ -0,0 +1,293 @@
> [...]
> +    const $body = document.body;
> +
> +    // Allows applying rules that would break usability without JS
> +    $body.classList.add("with-javascript");
> +
> +    // Adds the expected viewport tag dynamically.
> +    // This is because the current docbook output will not add one.
> +    const metaTag = document.createElement("meta");

Something like this in `parameters.xsl` should work:
```xml
<xsl:template name="user.head.content">
 <meta name="viewport" content="width=device-width, initial-scale=1" />
</xsl:template>
```
