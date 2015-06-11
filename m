From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add miscellaneous OCaml Packages
Date: Thu, 11 Jun 2015 19:32:09 +0000
Message-ID: <8291.c111254227@nixpkgs.nixlore.dev>
In-Reply-To: <8291@nixpkgs.nixlore.dev>
References: <8291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8291#issuecomment-111254227
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl:
I've added version numbers (oops) and myself as maintainer.

In the case of bitstring, would you reccomend that I make a package pointing at a git snapshot then? My end goal is to build a package which depends both on cohttp and bitstring, and the cohttp derivation currently has a minimum OCaml version of 4.02.

As far as fixing ocamlbuild goes, the OCaml maintainers [think this is hard](http://caml.inria.fr/mantis/view.php?id=6605) and have punted on it until sometime after the release of 4.02.2. Their suggested solution, putting camlp4 into the compiler directory, is not really nix-compatible, and would require me to modify deeper/more important packages (e.g. the ocaml package). I agree that it would be nice to have a fixed ocamlbuild, but that seems to leave the realm of packaging and go into working on OCaml's tooling.
