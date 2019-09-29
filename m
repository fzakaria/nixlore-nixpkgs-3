From: "jedossa" <jedossa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] dotty: 0.14.0-RC1 -> 0.19.0-RC1
Date: Sun, 29 Sep 2019 23:31:25 +0000
Message-ID: <70037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70037
X-GitHub-Login: jedossa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[dotty-0.18.1](https://github.com/lampepfl/dotty/releases/tag/0.18.1)

### Notable Changes

  **Language**
- Implement `@main` functions
- Allow infix operators at start of line
- Drop do while
- Alternative Syntax for Control Expressions
- Allow significant indentation syntax
- Change indentation rules to allow copy-paste
- Switch to the 2.13 standard library
- Allow collective parameters for extension methods
- Implement generic number literals

**Metaprogramming**
- Add `toExprOfTuple` in scala.quoted
- Make `toExprOfTuple` produce tuples with precise types
- Add `quoted.Liftable[TupleN]` with N > 22 to the stdlib
- Add `quoted.Liftable[BigInt]` and `quoted.Liftable[BigDecimal]` to the stdlib
- Add quoted ExprOps toExprOfSeq
- Re-contextualize Liftable.toExpr
- `toExprOfTuple` method with precise types
-Factor out staging from the core of scala.quoted
- Add `scala.quoted.Liftables` to the stdlib
- Remove scala.quoted.QuoteError
- Create dotty-staging library

**Type class derivation**
- Add documentation for type class derivation
- Removed redundant Shape type
- Support implicit scope augmentation for Mirror

**Other**
-  [DOC] Add ScalaDays 2019 talks
- Release sbt-dotty 0.3.4, future-proof isDotty
- In Scala.js mode, compile all lazy vals as thread-unsafe.

[dotty: 0.19.0-RC1](https://github.com/lampepfl/dotty/releases/tag/0.19.0-RC1)

### Notable Changes

### Syntax
- Make indentation significant in old-style control syntax
- Don't require colon after class or object signatures
- Replace the[...] by summon[...]
- Allow `given` bindings in patterns
- Replace `delegate match` with `summonFrom`.
- Switch to `?` for wildcard types
- Require (...) around parameters of a lambda
- Drop old syntax styles for givens

**Macros**
- Upgrade to scala-library 2.13.1
- Detect macro dependencies within the current run
- Add dotty-staging.g8 in the staging documentation
- Intrinsify scala.compiletime.testing.typeChecks

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @karolchmist

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70037
base-commit: 8519cd1aa0e0874dedefc1f850cf611f6abc8d57
