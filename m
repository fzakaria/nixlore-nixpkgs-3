From: "ar1a" <ar1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] RFC: Emacs 27 derivation
Date: Mon, 02 Sep 2019 14:30:50 +0000
Message-ID: <65300.rc319981530@nixpkgs.nixlore.dev>
In-Reply-To: <65300.rc319761096@nixpkgs.nixlore.dev>
References: <65300@nixpkgs.nixlore.dev> <65300.rc319761096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65300#discussion_r319981530
X-GitHub-Login: ar1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/head.nix b/pkgs/applications/editors/emacs/head.nix
> @@ -0,0 +1,160 @@
> [...]
> +  CFLAGS = "-DMAC_OS_X_VERSION_MAX_ALLOWED=101200";
> +
> +  nativeBuildInputs = [ pkgconfig ]
> +    ++ lib.optionals srcRepo [ autoconf automake texinfo ]
> +    ++ lib.optional (withX && (withGTK3 || withXwidgets)) wrapGAppsHook;
> +
> +  buildInputs =
> +    [ ncurses gconf libxml2 gnutls alsaLib acl gpm gettext ]

thanks! i've made this change
