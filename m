From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam, aspcud: init packages for external solver
Date: Mon, 29 Aug 2016 08:13:22 +0000
Message-ID: <16938.c243060327@nixpkgs.nixlore.dev>
In-Reply-To: <16938@nixpkgs.nixlore.dev>
References: <16938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16938#issuecomment-243060327
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`clasp` does not build on NixOS: the configure script calls `/bin/bash`. This can be fixed by adding a `preConfigure = "patchShebangs ./configure.sh"` attribute to the `clasp` derivation.

@hakuch would you like to list yourself as maintainer of these packages?

The license of `aspcud` should be `gpl3Plus` rather than `gpl3` (this is what `./aspcud -v` tells me).
