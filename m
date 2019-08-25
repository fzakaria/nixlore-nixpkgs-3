From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.uuidm: 0.9.6 -> 0.9.7
Date: Sun, 25 Aug 2019 20:38:34 +0000
Message-ID: <67015.c524661895@nixpkgs.nixlore.dev>
In-Reply-To: <67015@nixpkgs.nixlore.dev>
References: <67015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67015#issuecomment-524661895
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ocaml/opam-repository/blob/master/packages/uuidm/uuidm.0.9.7/opam#L11

tl;dr uuidm 0.9.7 is an OCaml 4.03+ package, so it failing on 4.01 is unsurprising.

There are only two packages in nixpkgs currently using uuidm: BAP, and alcotest.
alcotest currently requires 4.03+, and latest BAP (which we haven't upgraded to yet) is 4.04+

My reccomendation is to disable uuidm for <4.03 with an assert (similar to
https://github.com/NixOS/nixpkgs/blob/257c6529b1d6feefe118e150b3ed15c9cf005aa0/pkgs/development/ocaml-modules/ocaml-cairo/default.nix#L7
) and for the OCaml maintainers to investigate removing 4.01 in general, since most of the OCaml ecosystem has moved beyond it.

If you want to keep uuidm support for OCaml 4.01, consider a construction like:
https://github.com/NixOS/nixpkgs/blob/17a27216809238e8c4c36cc9ffd63a8753341fb6/pkgs/top-level/ocaml-packages.nix#L33
while keeping the old version.
