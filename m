From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.muffin: init at 4.4.2
Date: Tue, 17 Mar 2020 11:43:11 +0000
Message-ID: <78117.rc393618815@nixpkgs.nixlore.dev>
In-Reply-To: <78117.rc393058448@nixpkgs.nixlore.dev>
References: <78117@nixpkgs.nixlore.dev> <78117.rc393058448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78117#discussion_r393618815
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

`autoreconfHook` just runs `autoreconf`, just like `autogen.sh`:

https://github.com/NixOS/nixpkgs/blob/4ad4523600c293a03ca2d51b1bee61e83170de90/pkgs/build-support/setup-hooks/autoreconf.sh#L5

The flags are indeed passed in `configurePhase`.
