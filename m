From: "maggesi" <maggesi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Ocaml oasis
Date: Thu, 06 Feb 2014 22:48:11 +0000
Message-ID: <1643.c34383772@nixpkgs.nixlore.dev>
In-Reply-To: <1643@nixpkgs.nixlore.dev>
References: <1643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1643#issuecomment-34383772
X-GitHub-Login: maggesi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right: it doesn't work with OCaml 3.  The current version of ocaml_oasis depends on a recent version of typeconv which doesn't support OCaml 3 anymore.

However it works for OCaml 4.  E.g. try to build ocamlPackages_4_01_0.ocaml_oasis.

In my opinion ocaml 3 should be maintained only for compatibility with old packages and we should move to ocaml 4 as the default version and as the basis for new packages.  I already submitted a proposal about this: http://article.gmane.org/gmane.linux.distributions.nixos/12178, https://github.com/NixOS/nixpkgs/pull/1625.
