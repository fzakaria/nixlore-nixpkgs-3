From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: cross-fixes (memcached, opendkim, gdb, tcl, xorg*)
Date: Wed, 12 Dec 2018 07:28:16 +0000
Message-ID: <51893.rc240904683@nixpkgs.nixlore.dev>
In-Reply-To: <51893.rc240872458@nixpkgs.nixlore.dev>
References: <51893@nixpkgs.nixlore.dev> <51893.rc240872458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51893#discussion_r240904683
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -251,6 +252,8 @@ self: super:
>  
>    libXvMC = super.libXvMC.overrideAttrs (attrs: {
>      outputs = [ "out" "dev" "doc" ];
> +    configureFlags = attrs.configureFlags or []
> +      ++ malloc0ReturnsNullCrossFlag;

Only had tested the build of a part of `xorg.*`, this is most probably just fine.
