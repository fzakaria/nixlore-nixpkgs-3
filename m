From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Standard gentoo-like "use" flags across nixpkgs
Date: Mon, 08 Feb 2016 17:38:11 +0000
Message-ID: <12877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12877
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before telling me nix already supports this, hear me out :smile: 

Take a "headless" Nix (NixOS or otherwise) system. A whole load of packages have slightly different options to disable GUI components, but none of them are standardized, and thus we can end up with a completely headless server bundling a ton of graphics stuff because it depends for example on `pinentry` which optionally supports a GUI prompt and thus pulls in a ton of graphical crap.

What if we instituted a set of standard flags that would be available through `stdenv` that would help us determine those options? For example:

``` nix
{ stdenv, fetchurl, mesa, gnome }:

stdenv.mkDerivation {
  buildInputs = stdenv.lib.optional (!stdenv.flags.headless) [ mesa gnome ];
}
```

And then our closures get small again. Individual packages could still keep ad-hoc flags in their parameter set, but this would help us standardize on a set of common flags of this sort.

Off the top of my head, I'd start with these common flags:
- `headless`: disable any GUI components
- ~~`hardened`: use any additional package-specific hardening measures available (the `stdenv` would also apply some default hardening steps, but certain packages might need additional knowledge of this)~~ [this is already on by default, now]
- `monolingual`: get rid of language translations (and default to whatever you specify if not english)

There are probably others, but I think we could get a lot of value out of just these two.

cc:
- @edolstra @shlevy @vcunat: general knowing of things
- @globin @thoughtpolice: probably care about the `hardened` flag

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12877
