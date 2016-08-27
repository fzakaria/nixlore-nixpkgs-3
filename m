From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam, aspcud: init packages for external solver
Date: Sat, 27 Aug 2016 23:23:33 +0000
Message-ID: <16938.c242946396@nixpkgs.nixlore.dev>
In-Reply-To: <16938@nixpkgs.nixlore.dev>
References: <16938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16938#issuecomment-242946396
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hakuch: `gringo` fix for clang stdenvs here: https://github.com/henrytill/nixpkgs/commit/df65b281b3605f392d8bb35d449eacec021e13bd. Unfortunately, GitHub won't let me open a PR against your fork.

However, `aspcud` seems to depend on `boost155` which is currently broken on OS X (https://github.com/NixOS/nixpkgs/issues/17759), and bumping to `boost` (currently, `boost-1.60.0`) causes the `aspcud` build to fail.

So it looks like we have a few choices:
1. Don't depend on `aspcud` on OS X.  While, as mentioned above, the internal solver doesn't seem to be strong enough for everyday usage at this point, it is possible to work around this using a remote solver like http://cudf-solvers.irill.org/index.html.
2. Don't make `opam` depend on `aspcud` on other platforms, since, technically speaking, it is an optional (but _recommended_) runtime dependency.
3. Remove OS X support for `opam` until the above issue with `boost155` is fixed.  This is probably not a good idea, as some of our OCaml modules use `opam-installer --script` in their build steps.

I'm in favor of the first choice.

cc OCamlers @vbgl @wizeman @FlorentBecker @ericbmerritt ... any opinions?
