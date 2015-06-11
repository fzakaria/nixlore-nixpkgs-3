From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add miscellaneous OCaml Packages
Date: Thu, 11 Jun 2015 18:55:51 +0000
Message-ID: <8291.c111239112@nixpkgs.nixlore.dev>
In-Reply-To: <8291@nixpkgs.nixlore.dev>
References: <8291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8291#issuecomment-111239112
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Here are some remarks.

You may want to add yourself as maintainer of the packages that you introduce.

Bitstring-2.0.4 is broken in OCaml-4.02 (for instance, run the test suite and see test_18 fail). See e.g., https://code.google.com/p/bitstring/source/detail?r=5997a66d9b078d75f821eedc9ba615c9df321e98 for discussion.

I don’t see the point in fixing individual packages to make them compatible with the broken `ocamlbuild` (which doesn’t know where `camlp4` is). Let’s fix `ocamlbuild` first.

Please make sure that all your packages (e.g., `piqi`) have a version number as part of their names.
