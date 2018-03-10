From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ibus-kkc engine support
Date: Sat, 10 Mar 2018 12:05:48 +0000
Message-ID: <34416.rc173620483@nixpkgs.nixlore.dev>
In-Reply-To: <34416.patch.5e95787de90d@nixpkgs.nixlore.dev>
References: <34416@nixpkgs.nixlore.dev> <34416.patch.5e95787de90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34416#discussion_r173620483
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/libkkc/default.nix b/pkgs/tools/inputmethods/libkkc/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    intltool glib pkgconfig
> +  ];
> +
> +  buildInputs = [ marisa libkkc-data ];
> +
> +  propagatedBuildInputs = [ gnome3.libgee json_glib ];
> +
> +  configureFlags = [ "--disable-static --disable-silent-rules" ];

Shouldn't be needed too; static libraries are not built by default (tested by removing those and building).
