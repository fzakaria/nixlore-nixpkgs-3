From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages: remove dependency of $out on $doc
Date: Fri, 08 May 2020 14:27:18 +0000
Message-ID: <87267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87267
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Problem statement**: If the final goal is to just produce an executable (e.g. with `justStaticExecutables`), then the `doc` outputs are completely uninteresting. However, `rules_haskell` still fetches the `doc` output of all dependencies because of a runtime dependency (see details).
This is quite an overhead in practice, aka it makes CI without a permanent nix store a lot slower, because the `-doc` outputs have a considerable size.

Details:

The `haskellPackages` generic builder can split the `doc` output, this was added by @cleverca22 a while ago:

https://github.com/NixOS/nixpkgs/blob/7af4f066881fabddc31c41cc0194a87c3aaa02fe/pkgs/development/haskell-modules/generic-builder.nix#L80

However, the `$doc` output will contain the `.haddock` file, which is referenced by the `package.conf`  file in `$out` as `haddock-interfaces`, and thus makes every `$out` depend on its `$doc` output at runtime.


The html documentation in `doc` can grow to some megabytes in size, while the `.haddock` file is only a small percentage of that (it’s a simple binary file).
The `.haddock` file contains the data used e.g. by `ghci`’s `doc` command (docstrings as plain `String`s and symbol names).

An example of the `result/lib/ghc-8.8.3/package.conf.d/yaml-0.11.3.0-2nr6XpIyxjr5tjkYeQuXnR.conf` from the `haskellPackages.yaml` output:
```
…
haddock-interfaces:
    /nix/store/an4pjhnzrw3yxbg15gwpn1vwdbp0nfrd-yaml-0.11.3.0-doc/share/doc/yaml-0.11.3.0/html/yaml.haddock

haddock-html:
    /nix/store/an4pjhnzrw3yxbg15gwpn1vwdbp0nfrd-yaml-0.11.3.0-doc/share/doc/yaml-0.11.3.0/html
```

The `haddock-html` field is used by haddock proper, it is only a build-time dependency however.

### Possible Solutions:

So I’m fairly certain we can remove the `haddock-html` from `out` and only patch it back in for the build.

Con: removing the `haddock-html` fields from `$out` would destroy some of the uses of`ghcWithPackages`, since haddock wouldn’t be able to find the html files it can needs to link against.

---

An alternative approach I can think of: generate the GHC `.conf` into two separate outputs, one with the haddock dependencies and one without. The generic-builder would then reference the right output depending on whether `doHaddock` is `true` or `false`.

Con: more outputs, potentially breaks user code, so `$out` might have to simulate the current `$out` with the full config database at the previous place.

---

Another alternative approach is splitting the haddock phase into its own derivation.

Con: goes against the spirit of cabal, which expects things to be statefully declared in the `configure` phase.
Con-Con: Would probably lead us to split building the `Setup` binary into another separate derivation, which makes the generic builder more incremental.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87267
