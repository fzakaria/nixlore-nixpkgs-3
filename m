From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcj: fix build on Darwin
Date: Wed, 30 Jan 2019 18:21:27 +0000
Message-ID: <54578.rc252378359@nixpkgs.nixlore.dev>
In-Reply-To: <54578.rc251054059@nixpkgs.nixlore.dev>
References: <54578@nixpkgs.nixlore.dev> <54578.rc251054059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54578#discussion_r252378359
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7012,7 +7012,9 @@ in
>      profiledCompiler = false;
>      inherit zip unzip zlib boehmgc gettext pkgconfig perl;
>      inherit (gnome2) libart_lgpl;
> -  });
> +  }).overrideAttrs (oldAttrs: {
> +    strictDeps = stdenv.isDarwin;

You were right! We didn't need this, so I've dropped this change.
