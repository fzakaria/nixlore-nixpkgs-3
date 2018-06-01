From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Fixes doc auto-formatting oopsies
Date: Fri, 01 Jun 2018 00:55:45 +0000
Message-ID: <41342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41342
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation for this change

### Documentation

![image](https://user-images.githubusercontent.com/132835/40815330-b6bdfa2e-6513-11e8-814e-6211c5958072.png)

(And other such examples can be found, see fixes.)

### Man pages
```
NIXOS-INSTALL(8)                                      NixOS Reference Pages                                     NIXOS-INSTALL(8)
NAME
       nixos-install __ - install bootloader and NixOS
SYNOPSIS
       nixos-install [-I path] [--root root] [--system path] [--no-channel-copy] [--no-root-passwd] [--no-bootloader]
                     [{--max-jobs | -j }number] [--coresnumber] [--optionnamevalue] [--show-trace] [--help]

```
```
       --optionnamevalue
           Set the Nix configuration option name to value.
```
Some options were broken like `--optionnamevalue` here.

This fixes them and ensures `xmlformat` won't.

## Explanation

The `xmlformat` documentation has these passages:
```
[19:55:42] <samueldr> Within a normalized block, runs of whitespace are converted to single spaces. Leading and trailing whitespace is discarded. Line-wrapping and indenting may be applied.
[19:55:53] <samueldr> In a non-normalized block, text nodes are not changed as long as they contain any non-whitespace characters
```
## Open questions

### Fixer tool

Should the fixer script be included in the repo the way I did it?

I'm really unsure. The commit was added *mainly* to show how it was fixed. I believe the commit can be safely `git rebase` dropped from the history. I'm ready to remove traces of the tool from the history :).

Though, there is *some* value in having a tool that passes the XML files through ruby+REXML: it would [normalise some stuff in our files](https://gist.github.com/samueldr/43df6b95da84c470287feb1b080952d2). Those normalisations haven't been added to the commits, but it would mainly ensure one type of quotes would be used (configurable) and would fix some XML weirdness that xmlformat doesn't care about.

The separate tool for *more fixing* can and should be discussed in a separate issue I believe.

## Things done

 1. Fixed the definition
 1. Added the fixing script
 1. Ran the formatter
 1. Ran the fixer
 1. Re-ran the formatter

This was done for both the `doc` and `nixos/doc` folders, and where there was changes, a commit was made. Do note that `make format` was ran until there were no more changes, as `xmlformat` apparently isn't idempotent, or at least, its output isn't deterministic in a way that re-running it can lead to more changes.

Once all fixed, I did a high-level visual overview of the generated HTML, it *looks like* everything was caught, but it's hard to be entirely sure. If there are other sections exhibiting the same breakage, the fix is known.

The changes have been made to 18.03 *as this break manpages and documentation*.

See #41344

## To test  / check

I would HIGHLY suggest **reading each commit** as otherwise all the XML soup will quickly make you dizzy.

* * *

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - ❌ macOS
   - ❌ other Linux distributions
- ❌ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- 🆖 Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- 🆖 Tested execution of all binary files (usually in `./result/bin/`)
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @grahamc as we went back and forth looking at the issue; I would like someone else to take a look at the PR too.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41342
base-commit: 02b77eaf4a6ff64adc5b1dc664dfadbcaaf8a664
