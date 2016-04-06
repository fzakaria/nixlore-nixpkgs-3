From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opam missing 'unzip' runtime dependency
Date: Wed, 06 Apr 2016 11:36:09 +0000
Message-ID: <14466.c206326230@nixpkgs.nixlore.dev>
In-Reply-To: <14466@nixpkgs.nixlore.dev>
References: <14466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14466#issuecomment-206326230
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the failing assertion and the old version of menhir, the problem is that the default version of ocaml on nixos is still 4.01 -- don't know why, it maybe worth submitting a PR about this -- which is too old for core and the recent versions of menhir.
So `nixos.ocamlPackages_4_02.core` and `nixos.ocamlPackages_4_02.menhir` are working and more up-to-date.

(And for the original issue, It suppose it makes sense to add `unzip` as a runtime dependency, but it seems to me that there are a few other ones -- at least ocaml itself and probably curl too -- that are also required).
