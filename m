From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/generators: add mkValueString to mkKeyValueDefault generator
Date: Fri, 10 Nov 2017 13:25:44 +0000
Message-ID: <31481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31481
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This means the generation of values can now be influenced, even down from e.g.
an INI generator.
Breaks the interface of `mkKeyValueDefault` to match its interface to other
generator functions. It might me sensible to rename `mkKeyValue` and
`mkKeyValueSet` to conform to the `toX`-style of generator functions.

- [x] tested by running `lib/tests/misc.nix`
- [x] used new argument in project

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31481
base-commit: 20b6b3cf0ecab2c580d46c44cdd827bdce4a5f77
