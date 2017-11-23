From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FeedReader 2.0
Date: Thu, 23 Nov 2017 18:28:57 +0000
Message-ID: <26090.rc152858136@nixpkgs.nixlore.dev>
In-Reply-To: <26090.patch.5d88b73cef17@nixpkgs.nixlore.dev>
References: <26090@nixpkgs.nixlore.dev> <26090.patch.5d88b73cef17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26090#discussion_r152858136
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/feedreader/default.nix b/pkgs/applications/networking/feedreaders/feedreader/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      -DCMAKE_INSTALL_PREFIX=$out \
> +      -DCMAKE_INSTALL_LIBDIR=lib \
> +      .
> +    make
> +  '';
> +
> +  preFixup = ''
> +    glib-compile-schemas $out/share/gsettings-schemas/${name}/glib-2.0/schemas

~~Schemas are customarily compiled in `postInstall` phase.~~ Edit: Nevermind, the glib setup hook moves them only in `preFixup`.
