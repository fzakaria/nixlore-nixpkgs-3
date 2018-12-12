From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: cross-fixes (memcached, opendkim, gdb, tcl, xorg*)
Date: Wed, 12 Dec 2018 03:31:48 +0000
Message-ID: <51893.rc240872458@nixpkgs.nixlore.dev>
In-Reply-To: <51893.patch.048c48f40598@nixpkgs.nixlore.dev>
References: <51893@nixpkgs.nixlore.dev> <51893.patch.048c48f40598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51893#discussion_r240872458
X-GitHub-Login: Ericson2314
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

@globin I assume your stuff covers this?
