From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Thu, 24 Apr 2014 08:24:45 +0000
Message-ID: <247.c41255168@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-41255168
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposal for gdk-pixbuf loaders and im modules @PkmX .
First note that GDK_PIXBUF_MODULE_FILE and GTK_IM_MODULE_FILE are not paths, but a single file.
I prefer wrapping programs instead of doing nixos activation for two reasons:
1. Whenever it's possible, I prefer doing it in functional local-state rather than imperative global-state.
2. Apps can be used outside of nixos if they are correctly wrapped with sane defaults.

The current approach to GDK_PIXBUF_MODULE_FILE has the following drawbacks:
1. The same file with the same contents gets created for each package that has gdk_pixbuf build input.
2. Even if the package does not rely on GDK_PIXBUF_MODULE_FILE, the loaders.cache file gets created.

This approach also has some advantages:
1. $GDK_PIXBUF_MODULE_FILE is exported at build time, and it may be used for generating images from svg (gnome themes standard for example).
2. The loaders.cache is filled in based on the build inputs of the package being built. This is not much of a feature, after all we always use gdk_pixbuf and librsvg as loaders.

Proposal: gdk-pixbuf-loaders

```
{ stdenv, gdk_pixbuf, librsvg }:

stdenv.mkDerivation {
  name = "gdk-pixbuf-loaders";

  builder = builtins.toFile "builder.sh" ''
    cat "${gdk_pixbuf}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache" > $out
    cat "${librsvg}/lib/gdk-pixbuf/loaders.cache" >> $out
  '';
}
```

Then wrap with `--set GDK_PIXBUF_MODULE_FILE "${gdk-pixbuf-loaders}"`.
By default loaders will be gdk_pixbuf and librsvg. If we ever need more loaders etc., I don't think that's a problem, we can fix / conditionate the derivation.

Disadvantage: $GDK_PIXBUF_MODULE_FILE is not known at build time for some packages needing it (which should be a few packages I hope), unless:
1. gdk-pixbuf-loaders has a setup-hook and it's used as build input, which makes sense if the package needs loaders at build time.
2. the derivation itself exports the needed variable.

Whether to choose between 1 or 2 depends on how many packages rely upon the $GDK_PIXBUF_MODULE_FILE variable being available at build time.

This applies to gtk im modules as well.
