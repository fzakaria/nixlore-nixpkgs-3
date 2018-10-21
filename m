From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME: nautilus asks to install glib-networking to access HTTPS resources
Date: Sun, 21 Oct 2018 19:33:13 +0000
Message-ID: <48789.c431697162@nixpkgs.nixlore.dev>
In-Reply-To: <48789@nixpkgs.nixlore.dev>
References: <48789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48789#issuecomment-431697162
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that should work.

Though, if you want to override GNOME packages properly (for other packages in the `gnome3` attribute set to see the overriden package), I think you need something like:

```nix
(self: super: {
  gnome3 = super.gnome3.overrideScope (gsuper: gself: {
    nautilus = gsuper.nautilus.overrideAttrs (oldAttrs: {
      buildInputs = oldAttrs.buildInputs ++ [ super.glib-networking ];
    }); 
  });
})
```

IIRC, the order of arguments for `overrideScope` is swapped.

I am fairly certain quitting with `nautilus -q` should be enough after the rebuild.
