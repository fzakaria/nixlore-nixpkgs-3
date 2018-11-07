From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build pandoc/pandoc-crossref on stable nixos
Date: Wed, 07 Nov 2018 17:09:53 +0000
Message-ID: <49875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49875
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
Failures:

  test/test-pandoc-crossref.hs:290:25:
  1) LaTeX.Labels Tbl labels
       expected: "\\hypertarget{tbl:some_table1}{}\n\\begin{longtable}[]{@{}@{}}\n\\caption{\\label{tbl:some_table1}A table}\\tabularnewline\n\\toprule\n\\tabularnewline\n\\midrule\n\\endfirsthead\n\\toprule\n\\tabularnewline\n\\midrule\n\\endhead\n\\tabularnewline\n\\bottomrule\n\\end{longtable}\n\ntbl.~\\ref{tbl:some_table1}"
        but got: "\\hypertarget{tbl:some_table1}{}\n\\begin{longtable}[]{@{}@{}}\n\\caption{\\label{tbl:some_table1}A table}\\tabularnewline\n\\toprule\n\\endhead\n\\tabularnewline\n\\bottomrule\n\\end{longtable}\n\ntbl.~\\ref{tbl:some_table1}"

  To rerun use: --match "/LaTeX/Labels/Tbl labels/"

Randomized with seed 470731765

Finished in 0.1354 seconds
49 examples, 1 failure
Test suite test-pandoc-crossref: FAIL
Test suite logged to:
dist/test/pandoc-crossref-0.3.2.1-test-pandoc-crossref.log
1 of 2 test suites (1 of 2 test cases) passed.
builder for '/nix/store/c88qmx63rk2hml6nl8rh7jg45xlv8y1s-pandoc-crossref-0.3.2.1.drv' failed with exit code 1
error: build of '/nix/store/c88qmx63rk2hml6nl8rh7jg45xlv8y1s-pandoc-crossref-0.3.2.1.drv' failed
```

### Steps to reproduce

`nix-shell` with this: http://git.imag-pim.org/imag/tree/doc/default.nix

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.932.09195057114 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.932.09195057114"`
 - channels(m): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49875
