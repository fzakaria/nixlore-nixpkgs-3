From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway-beta: init at 1.0-beta1
Date: Tue, 23 Oct 2018 17:31:08 +0000
Message-ID: <48829.rc227491580@nixpkgs.nixlore.dev>
In-Reply-To: <48829.patch.da889a5c31a7@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev> <48829.patch.da889a5c31a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829#discussion_r227491580
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/beta.nix b/pkgs/applications/window-managers/sway/beta.nix
> @@ -0,0 +1,43 @@
> [...]
> +    pkgconfig meson ninja
> +  ] ++ stdenv.lib.optional buildDocs [ asciidoc libxslt docbook_xsl ];
> +
> +  buildInputs = [
> +    wayland wlc libxkbcommon pcre json_c dbus
> +    pango cairo libinput libcap pam gdk_pixbuf libpthreadstubs
> +    libXdmcp wlroots wayland-protocols
> +  ];

You can drop `wlc`. I'm not sure if `libXdmcp` and `libpthreadstubs` are still required (it builds fine without them but I didn't verify if they're really not required - they aren't listed [here](https://github.com/swaywm/sway#compiling-from-source) as well).
