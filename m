From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lib: File generators from Nix Expressions
Date: Thu, 17 Nov 2016 21:58:59 +0000
Message-ID: <20507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20507
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Many packages require config files in standardized formats to work. Nix expressions contains very generic data structures (scalars, attribute sets, lists) that can be mapped to these formats. As long as

    nix expression -> format

is a surjective relation (every value in format can be represented by nix expressions), we can create a generator for that format that makes it possible to write the config directly in nix expressions.

Generators can be used nicely for NixOS modules, where options that map to config files need to be created often.

Included are generators for `INI`, `JSON` and `YAML` formals (the latter two directly use `builtins.toJSON` at the moment, but are included for the sake of a consistent API for generators).

The diff of this PR is a bit big because I indented part of the functions manual.

###### Things done
 
- [x] ran unit tests
- [x] built and inspected manual output

cc @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20507
base-commit: 711a42e03aa44439142bb820319c0d61a6faa7ae
