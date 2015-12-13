From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Add library function for building Stack projects.
Date: Sun, 13 Dec 2015 19:25:56 +0000
Message-ID: <11687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11687
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haskell Stack now has first-class support for Nix environments. If
a project has a `shell.nix` file, building in the environment can be
done in one of two ways:

```
$ nix-shell
$ buildPhase
```

or equivalently for those that are not familiar with Nix commands,

```
$ stack [--nix] build
```

See [here](www.tweag.io/blog/stack-nix-portable-reproducible-builds) and[here](https://github.com/commercialhaskell/stack/blob/master/doc/nix_integration.md) for more background.

But to write a valid `shell.nix` file that works with Stack, currently
one needs to include a few details that essentially leak
implementation concerns, which at any rate makes it all a rather
verbose experience.

This PR proposes to add a Stack project "builder" to Nixpkgs. It's
a single function mapped to `haskell.buildStackProject`, modeled on
similar precedents in Nixpkgs such as `buildRustPackage` and
`melpaBuild`. Example usage:

```
haskell.buildStackProject {
  name = "HaskellR";
  buildInputs = [ python34Packages.ipython R zeromq zlib ];
}
```

The above determines an environment including the system dependencies
needed for letting `stack` compile the whole project including its
Haskell dependencies. Conceptually, this feature is similar to
`python3.buildEnv`.

Two things to note:
1. the intention here is to let users manage their Haskell
   dependencies via Stack, as Stack users normally do (so Nix only
   handles system dependencies).
2. stack projects are not Haskell packages. Stack's notion of
   "project" is more closely related to the Nix notion of
   "environment" than it is to the Nix notion of "package". Projects
   are composed of packages. Projects can't depend on other projects.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11687
base-commit: 247e248a4640681762d873068122cef3fbc53f7e
