From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml opam camlp4 findlib issue
Date: Wed, 08 Jun 2016 09:33:48 +0000
Message-ID: <16054.c224538375@nixpkgs.nixlore.dev>
In-Reply-To: <16054@nixpkgs.nixlore.dev>
References: <16054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16054#issuecomment-224538375
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say this isn't a nixos issue, neither an opam one, it's just that opam assumes that if you're using the system compiler, you also have camlp4 installed. So in your case, either installing camlp4 via nix [1], either install ocaml via opam should fix it.

(In general, i'd recommend not to mix both, so either using only nix -- which works great for ocaml ;), either only opam)

[1] This only works if you install both via `nix-env` and not using `nix-shell`, as opam assumes that camlp4 is installed under the same path as the compiler, which isn't the case in a nix-shell

EDIT : In fact, installing camlp4 via nix probably won't work because it would have to be installed under the same prefix as ocaml in the nix store, which is impossible.
