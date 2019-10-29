From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.snuggs: 1.4.3 -> 1.4.7
Date: Tue, 29 Oct 2019 08:58:21 +0000
Message-ID: <72226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72226
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
noticed it was broken while reviewing another package
```
builder for '/nix/store/6pbqqq6bl1s91kf4yhdnn5q02zaafl4k-python3.7-snuggs-1.4.3.drv' failed with exit code 1; last 10 log lines:
          assert excinfo.value.offset == 3
          exception_options = ['expected a function or operator',
                               'Expected {Forward: ... | Forward: ...}']
  >       assert str(excinfo.value) in exception_options
  E       assert 'Expected {Forward: Group:({{{{Suppress:("(") map | partial} {{{"nil" | : ...} | * | + | / | - | & | | | <= | < | == |... starting with \' ending with \' | quoted string, starting with " ending with "}}]...} Suppress:(")")})}, found \'b\' ' in ['expected a function or operator', 'Expected {Forward: ... | Forward: ...}']
  E        +  where 'Expected {Forward: Group:({{{{Suppress:("(") map | partial} {{{"nil" | : ...} | * | + | / | - | & | | | <= | < | == |... starting with \' ending with \' | quoted string, starting with " ending with "}}]...} Suppress:(")")})}, found \'b\' ' = str(ExpressionError('Expected {Forward: Group:({{{{Suppress:("(") map | partial} {{{"nil" | : ...} | * | + | / | - | & | |...starting with \' ending with \' | quoted string, starting with " ending with "}}]...} Suppress:(")")})}, found \'b\' '))
  E        +    where ExpressionError('Expected {Forward: Group:({{{{Suppress:("(") map | partial} {{{"nil" | : ...} | * | + | / | - | & | |...starting with \' ending with \' | quoted string, starting with " ending with "}}]...} Suppress:(")")})}, found \'b\' ') = <ExceptionInfo ExpressionError tblen=3>.value

  test_snuggs.py:220: AssertionError
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @
```
[6 built, 1 copied (33.3 MiB), 7.2 MiB DL]
https://github.com/NixOS/nixpkgs/pull/72226
6 package were build:
python27Packages.rasterio python27Packages.snuggs python37Packages.rasterio python37Packages.snuggs python38Packages.rasterio python38Packages.snuggs
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72226
base-commit: 00084002220962757e4481c29955eb3e1eacad23
