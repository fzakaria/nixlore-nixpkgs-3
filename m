From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-generic: add meta attribute checking
Date: Mon, 01 May 2017 22:06:15 +0000
Message-ID: <25304.c298445478@nixpkgs.nixlore.dev>
In-Reply-To: <25304@nixpkgs.nixlore.dev>
References: <25304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25304#issuecomment-298445478
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example, @oxij wonders is there a way to display notices that there are two different `torbrowser` packages (from source and binary) now.

While my wishes are related, its not exactly the same use case, AFAICS.

E.g. I don't want users of `tor-browser-bundle-bin` to see the warning,
only those who use the old `torbrowser` attr.

On a second thought, though, its probably possible to do something like

~~~~
torbrowser = withWarning "..." tor-browser-bundle-bin;
~~~~

in `all-packages.nix` with `withWarning` generating new derivation with
a warning in meta. Then I would even vote for evaluating such warning in
`nix-env -i`.

On a related note. Having a way to catch `assert` failures in
derivations would be nice too.

I want to fuzz boolean package options and check that packages build
with all possible combinations of them, directly in nix, but nix has no
`catch`.

Rewriting assertions to be a list in `meta` that gets inspected only on
derivation build attempt would work for that use case too.
