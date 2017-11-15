From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Wed, 15 Nov 2017 20:55:57 +0000
Message-ID: <31150.c344725470@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-344725470
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@P-E-Meunier 
Other way around: it would import the generated expression, use `overrideAttrs` to inject foreign dependencies as necessary, and then downstream expressions (e.g. all-packages.nix) would import the override expression instead of the generated expression. For example:
```nix
let generated = import ./generated.nix; in
generated // (with generated; {
  libsqlite3_sys_0_8_1 = libsqlite3_sys_0_8_1.overrideAttrs (old: { buildInputs = [ pkgs.sqlite pkgs.pkgconfig ]; });
})
```
Or similar. I'm not sure what changes, if any, might be necessary to ensure generated dependencies on `libsqlite3_sys_0_8_1` would get the overridden version (look up dependencies via a `self` function argument, perhaps?), but nixpkgs does this everywhere so I assume it's straightforward.

Updating version numbers might be annoying, but certainly much less annoying than preserving changes to generated code.
