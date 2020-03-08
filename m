From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phodav: 2.3 -> 2.4
Date: Sun, 08 Mar 2020 13:46:06 +0000
Message-ID: <82040.rc389370967@nixpkgs.nixlore.dev>
In-Reply-To: <82040.patch.41543d88ca5d@nixpkgs.nixlore.dev>
References: <82040@nixpkgs.nixlore.dev> <82040.patch.41543d88ca5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82040#discussion_r389370967
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/phodav/default.nix b/pkgs/tools/networking/phodav/default.nix
> @@ -2,20 +2,21 @@
> [...]
>    mesonFlags = [
>      "-Davahi=disabled"
>      "-Dsystemd=disabled"
>      "-Dgtk_doc=disabled"
> +    "-Dudev=disabled"
>    ];
>  
>    nativeBuildInputs = [ libsoup pkgconfig meson ninja ];

The dev and lib parts of this package could be split off, so dependencies (like spice-gtk) wouldn't need to ship the binaries and include files of this derivation.

```suggestion
  nativeBuildInputs = [ libsoup pkgconfig meson ninja ];

  outputs = [ "out" "dev" "lib" ];
```

I tested this and it seems to work as expected. I'm fairly new to Nix though, perhaps a more experienced maintainer can comment on whether this is a good idea :)

(excuse the suggestion formatting, should've made it on an empty line)
