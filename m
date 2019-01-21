From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 22:40:32 +0000
Message-ID: <54425.rc249595744@nixpkgs.nixlore.dev>
In-Reply-To: <54425.r194779062@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.r194779062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249595744
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    cairosvg
> +    html5lib
> +    tinycss2
> +    cairocffi
> +    cssselect2
> +  ];
> +
> +  # OSError: cannot load library 'libgobject-2.0.so.0': libgobject-2.0.so.0: cannot open shared object file: No such file or directory

You may need to add `gobject-introspection` to `nativeBuildInputs`. I'm not sure if something like `gtk` is needed in `buildInputs` though.
