From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-tweak: init at 20.10.0
Date: Sun, 26 Apr 2020 18:58:04 +0000
Message-ID: <85955.rc415376570@nixpkgs.nixlore.dev>
In-Reply-To: <85955.patch.85ce8025883e@nixpkgs.nixlore.dev>
References: <85955@nixpkgs.nixlore.dev> <85955.patch.85ce8025883e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85955#discussion_r415376570
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/mate-tweak/default.nix b/pkgs/desktops/mate/mate-tweak/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  nativeBuildInputs = [
> +    wrapGAppsHook
> +    intltool
> +    python3Packages.distutils_extra
> +    gobject-introspection
> +  ];
> +
> +  buildInputs = [

This crashes on a non mate system with
```

(mate-tweak:27457): GLib-GIO-ERROR **: 14:56:12.502: Settings schema 'org.mate.session.required-components' is not installed
```

we need to put `mate-session` in `buildInputs` to provide the schema
