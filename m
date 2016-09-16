From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Janestreet
Date: Fri, 16 Sep 2016 17:27:41 +0000
Message-ID: <18572.c247659052@nixpkgs.nixlore.dev>
In-Reply-To: <18572@nixpkgs.nixlore.dev>
References: <18572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18572#issuecomment-247659052
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/janestreet/js-build-tools/blob/7ff35bb6451f241bb1a643f73f73d9d55fd36d94/ocamlbuild_goodies/jane_street_ocamlbuild_goodies.ml#L66-L74

It looks like they are expecting some BSD-like version of `stat` for which `-f` means something else, that is normally present on OSX. With Darwin + nix, it may be getting a more Linuxish `stat`.

I can't test on Darwin easily, but does someone who can want to test removing `| "Darwin"` from that top match and see if it fixes things? @vbgl
