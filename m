From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-gtk-theme: init at 2019-11-13
Date: Wed, 11 Dec 2019 20:11:15 +0000
Message-ID: <75494.rc356810194@nixpkgs.nixlore.dev>
In-Reply-To: <75494.rc356801877@nixpkgs.nixlore.dev>
References: <75494@nixpkgs.nixlore.dev> <75494.rc356801877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75494#discussion_r356810194
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pop-gtk/default.nix b/pkgs/data/themes/pop-gtk/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  installFlags = [
> +    "DESTDIR=${placeholder "out"}"
> +    "BASE_DIR=/share/themes"
> +  ];
> +
> +  preBuild = ''
> +    export HOME="$NIX_BUILD_ROOT"

No, it was to silence an error in inkscape when I was working on 3.1.2 version.
