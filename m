From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl support for polkit, add elogind
Date: Tue, 29 Oct 2019 00:48:06 +0000
Message-ID: <72057.rc339853542@nixpkgs.nixlore.dev>
In-Reply-To: <72057.patch.1ca49b80cb97@nixpkgs.nixlore.dev>
References: <72057@nixpkgs.nixlore.dev> <72057.patch.1ca49b80cb97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72057#discussion_r339853542
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/elogind/default.nix b/pkgs/applications/misc/elogind/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    gettext
> +    libxslt.bin # xsltproc
> +    docbook5 docbook_xsl docbook_xsl_ns docbook_xml_dtd_42 docbook_xml_dtd_45 # needed for docbook without Internet
> +    python3Packages.lxml # fixes: man/meson.build:111:0: ERROR: Could not execute command "/build/source/tools/xml_helper.py".
> +  ];
> +
> +  buildInputs =
> +    if enableSystemd then [udev] else [eudev];

```suggestion
    if enableSystemd then [ udev ] else [ eudev ];
```
