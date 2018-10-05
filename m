From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: Link to Definition
Date: Fri, 05 Oct 2018 15:15:40 +0000
Message-ID: <47920.rc223043458@nixpkgs.nixlore.dev>
In-Reply-To: <47920.patch.5daee73ce416@nixpkgs.nixlore.dev>
References: <47920@nixpkgs.nixlore.dev> <47920.patch.5daee73ce416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47920#discussion_r223043458
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/lib-function-locations.nix b/doc/lib-function-locations.nix
> @@ -0,0 +1,85 @@
> [...]
> +        </section>
> +      '')
> +      relativeLocs);
> +
> +in pkgs.writeText
> +    "locations.xml"
> +    ''
> +    <section xmlns="http://docbook.org/ns/docbook"

This file emits a big ol' XML doc which is xincluded by ID:
```xml
<section><title>lib.asserts.assertOneOf</title>
  <para xml:id="lib.asserts.assertOneOf">
  Located at
  <link
    xlink:href="https://github.com/NixOS/nixpkgs/blob/e1c892c29340157e921c5bd2a2489201fa5d2821/lib/asserts.nix#L38">lib/asserts.nix:38</link>
  in  <literal>&lt;nixpkgs&gt;</literal>.
  </para>
  </section>
<section><title>lib.attrsets.attrByPath</title>
  <para xml:id="lib.attrsets.attrByPath">
  Located at
  <link
    xlink:href="https://github.com/NixOS/nixpkgs/blob/e1c892c29340157e921c5bd2a2489201fa5d2821/lib/attrsets.nix#L24">lib/attrsets.nix:24</link>
  in  <literal>&lt;nixpkgs&gt;</literal>.
  </para>
  </section>
```
