From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages: Add `hpack` to configure phase
Date: Wed, 19 Apr 2017 02:29:06 +0000
Message-ID: <25010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25010
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since more and more projects are switching to https://github.com/sol/hpack for their default package description and stack already supports it out of the box, should we add an optional `hpack` step?

The simple logic would be like this:
- If `<package>.cabal` exists, use that
- Else run `hpack` and continue as always

`hpack` has pretty sane deps, except `yaml` is a Snoyman library and therefore depends on `conduit`.
It would be nicest to use a nixexpr-level-if so hpack would never land in the closure if no package uses it, but afaik conditions based on files existing in src-paths don’t exist on that level.

cc @peti, @cstrahan, @shlevy, @domenkozar, thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25010
