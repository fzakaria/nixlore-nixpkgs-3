From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes coq-8.3: requires OCaml 3.12 and lablgtk 2.14
Date: Sat, 20 Sep 2014 10:00:05 +0000
Message-ID: <4133.c56263498@nixpkgs.nixlore.dev>
In-Reply-To: <4133@nixpkgs.nixlore.dev>
References: <4133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4133#issuecomment-56263498
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With such an attribute `lablgtk` pointing to the last version, the
derivation `ocamlPackages_3_11_2.lablgtk` would be broken (as it is now).

Here the attribute is not one derivation but a family of derivations
indexed by the compiler version.

This is not knowledge about dependent packages. But about lablgtk itself:
it is wrong to try to build version X with compiler Y.
