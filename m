From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix static building for ocaml-ng
Date: Wed, 01 Jan 2020 11:33:48 +0000
Message-ID: <73820.c570045957@nixpkgs.nixlore.dev>
In-Reply-To: <73820@nixpkgs.nixlore.dev>
References: <73820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73820#issuecomment-570045957
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `configureFlags` attribute of the derivation for the OCaml compilers has a “flag” function that should help to deal with the discrepancies between old and new configure flags:

https://github.com/NixOS/nixpkgs/blob/5f5df51bf0b0278b2226158731b7bac214962848/pkgs/development/compilers/ocaml/generic.nix#L47
