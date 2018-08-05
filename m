From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] bash,texinfo: turn interactive versions into passthrus
Date: Sun, 05 Aug 2018 20:32:27 +0000
Message-ID: <44521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44521
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This patchset is a part of a bigger patchset (that needs a bit more work) that adds `getInteractive` to the lib (or maybe not, that is a subject to change) and then uses that to build user-facing environments. I.e. you, as a user, won't need to ask yourself "Do I need specify Y or YInteractive here?" after applying that patchset, you just say "Y" and it will then select the appropriate one for every instance. E.g. `bash` in FHS environments and NixOS shells will be automatically referenced as `bash.interactive`.

###### Notes

- b51ef9ece59be09c466d84b5387e5534d1458d3a is related, but unrelated (it's actually a piece of `doCheck` patchset), bundled here for simplicity.

- I do `let self =` thing here instead of pushing `self` attr from `all-packages.nix` because both `bash` and `texinfo` are used in `stdenv` stages. Doing this the other way like, e.g. python does, needs some really ugly changes to stdenv.

###### Things done

- [X] Writing from a system with that patchset applied. It worked before rebasing onto master.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44521
base-commit: f0814ec049e8b69547d7ffe1644c0267eba3d8d7
