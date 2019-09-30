From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] lib/types: Introduce lazyAttrsOf
Date: Mon, 30 Sep 2019 20:44:07 +0000
Message-ID: <70138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70138
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation for this change
This introduces `lazyAttrsOf`, which is like `attrsOf`, but lazy in its values. So a single attribute can be accessed without forcing all others.

The tradeoff is that it has worse support for conditional definitions, so when defining `foo.some-attr = mkIf false 10` for some `lazyAttrsOf` option `foo`, evaluating `foo ? some-attr` will be `true` even though it shouldn't be because of the `mkIf false`. So this option should ideally only be used where conditional definitions aren't needed.

I saw this originally in @oxij's https://github.com/NixOS/nixpkgs/pull/57123, where I thought the justification wasn't very convincing. But since then I found 2 other uses for such a type:
- Described in https://github.com/NixOS/nixpkgs/pull/70138#issuecomment-537696622. In short: By making `_module.args` be lazy in its values, we can evaluate parts of NixOS configurations without forcing all arguments. Conditional definitions are completely useless for module arguments, so this has no downside. This PR implements this.
- Described in https://github.com/NixOS/rfcs/pull/42#issuecomment-536747403. In short: It allows `lazyAttrsOf` values to depend on other values in the same `lazyAttrsOf` without having infinite recursion. This is very useful in case absent values are encoded with `nullOr`, in which case conditional definitions can be replaced with assigment of `null`.

Best reviewed commit-by-commit.

### TODO
- [x] Write test
- [x] Ensure backwards compatibility
- [x] Write docs, mentioning what the drawback of this is
- [x] Write comments and commit subject

cc @oxij @nbp @Profpatsch @rycee

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70138
base-commit: 112eea6b906f7f60d886deb9a15edd19b46e39c5
