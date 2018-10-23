From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sway-beta: init at 1.0-beta1
Date: Tue, 23 Oct 2018 17:22:42 +0000
Message-ID: <48829.rc227488320@nixpkgs.nixlore.dev>
In-Reply-To: <48829.patch.da889a5c31a7@nixpkgs.nixlore.dev>
References: <48829@nixpkgs.nixlore.dev> <48829.patch.da889a5c31a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48829#discussion_r227488320
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/beta.nix b/pkgs/applications/window-managers/sway/beta.nix
> @@ -0,0 +1,43 @@
> [...]
> +    repo = "sway";
> +    rev = version;
> +    sha256 = "0h9kgrg9mh2acks63z72bw3lwff32pf2nb4i7i5xhd9i6l4gfnqa";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkgconfig meson ninja
> +  ] ++ stdenv.lib.optional buildDocs [ asciidoc libxslt docbook_xsl ];

`[ asciidoc libxslt docbook_xsl ]` can be replaced with `[ scdoc ]`
