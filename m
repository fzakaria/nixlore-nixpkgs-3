From: "dunn" <dunn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git: link git-credential-netrc into $out/bin
Date: Sun, 20 Nov 2016 15:45:34 +0000
Message-ID: <20573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20573
X-GitHub-Login: dunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`git-credential-netrc` is a simple cross-platform credential helper that doesn't need to be compiled.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
     git-annex failed with an error that looks unrelated:
    ```
    {standard input}: Assembler messages:
    {standard input}: Warning: end of file not at end of a line; newline inserted
    {standard input}:354: Error: unknown pseudo-op: `.lcold'
    g++: internal compiler error: Killed (program cc1plus)
    ```
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20573
base-commit: 56c20d3014a41c50b3f02ffc72986fa243297e56
