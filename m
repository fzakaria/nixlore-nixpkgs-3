From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.muffin: init at 4.4.2
Date: Mon, 16 Mar 2020 14:20:23 +0000
Message-ID: <78117.rc393058448@nixpkgs.nixlore.dev>
In-Reply-To: <78117.patch.d2e24da576bc@nixpkgs.nixlore.dev>
References: <78117@nixpkgs.nixlore.dev> <78117.patch.d2e24da576bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78117#discussion_r393058448
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/muffin/default.nix b/pkgs/desktops/cinnamon/muffin/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    gtk-doc
> +    docbook_xsl
> +    docbook_xml_dtd_43
> +    docbook_xml_dtd_42
> +    docbook_xml_dtd_412
> +  ];
> +
> +  preAutoreconf = "NOCONFIGURE=1 ./autogen.sh";

We probably should not use `autoreconfHook` if we are running `autogen.sh` (it will run autoconf & co. twice). Instead we should add the dependencies explicitly and run this in `preConfigure`.
