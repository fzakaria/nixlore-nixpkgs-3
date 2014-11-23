From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gexiv2 should enable GI/gobject-introspection
Date: Sun, 23 Nov 2014 08:24:47 +0000
Message-ID: <5089.c64110533@nixpkgs.nixlore.dev>
In-Reply-To: <5089@nixpkgs.nixlore.dev>
References: <5089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5089#issuecomment-64110533
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think packages use things like:

```
makeFlags = "INTROSPECTION_GIRDIR=$(out)/share/gir-1.0/ INTROSPECTION_TYPELIBDIR=$(out)/lib/girepository-1.0";
```

(taken from `pkgs/desktops/gnome-3/3.12/misc/gitg/default.nix`).
