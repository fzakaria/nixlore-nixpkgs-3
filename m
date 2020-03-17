From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.muffin: init at 4.4.2
Date: Tue, 17 Mar 2020 11:40:21 +0000
Message-ID: <78117.rc393617402@nixpkgs.nixlore.dev>
In-Reply-To: <78117.rc393058448@nixpkgs.nixlore.dev>
References: <78117@nixpkgs.nixlore.dev> <78117.rc393058448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78117#discussion_r393617402
X-GitHub-Login: mkg20001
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

does autoreconf hook add any flags to autotools? otherwise those (like destination for installing or whatever) would be missed (unless that's fully handled by configure phase)
