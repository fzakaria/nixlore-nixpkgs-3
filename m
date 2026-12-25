From: "jay-mtl" <jay-mtl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.14-3.14.11-doc (html_search_scorer path resolved against CWD, not Doc/)
Date: Fri, 25 Dec 2026 14:03:50 +0000
Message-ID: <607229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607229
X-GitHub-Login: jay-mtl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05pre) — reproduced at `cdaea047fcab9e534ffff5011e32872ec500665d` (2026-12-24); still broken on master as of 2026-12-25.
- Introduced by `d6382c476c` "python314: 3.14.10 -> 3.14.11" (2026-12-08).

### Steps to reproduce
```bash
nix build nixpkgs#python3.doc
```
Note: the doc output is pulled into NixOS system closures automatically — the `system-path` buildEnv includes python3's `out` and `doc` outputs as one profile entry — so any system with `python3` in `environment.systemPackages` fails to build with this error.

### Can Hydra reproduce this build failure?

Not verified — reproduces locally on x86_64-linux.

### Relevant log output
```
FileNotFoundError: [Errno 2] No such file or directory: 'tools/static/search_scorer.js'
```
(during `sphinx-build -M html Doc .sphinx/html -v`)

### Analysis

1. CPython 3.14.11 added this to `Doc/conf.py`:

   ```python
   html_search_scorer = "tools/static/search_scorer.js"
   ```
   — a path relative to `Doc/`. The file `Doc/tools/static/search_scorer.js` is new in 3.14.11; 3.14.10's conf.py has no `html_search_scorer` line at all, which is why `python3.14-3.14.10-doc` built fine.
2. nixpkgs' sphinx hook (`pkgs/development/interpreters/python/hooks/sphinx-hook.sh`, `buildSphinxPhase`) invokes

   ```
   @sphinxBuild@ -M "${__builder}" "${__sphinxRoot}" ".sphinx/${__builder}" -v
   ```
   with CWD = the source root — it never cd's into the doc root.
3. Sphinx reads `html_search_scorer` with a plain `open()` resolved against the CWD (`sphinx/search/__init__.py`, `IndexBuilder.__init__`; the code is identical in Sphinx 9.1.0 and 9.2.0, so the sphinx 9.1 → 9.2 bump in the same snapshot is *not* the cause). From the source root it looks for `<root>/tools/static/search_scorer.js`, which does not exist — the real file is `<root>/Doc/tools/static/search_scorer.js`.
4. CPython's own docs build (`make -C Doc html`) runs with CWD = `Doc/`, where the relative path resolves — the conf.py value only works from inside `Doc/`.

### Local workaround
```nix
# overlay
python3 = prev.python3 // {
  doc = prev.python3.doc.overrideAttrs (old: {
    preBuildSphinx = ''
      [ -e tools ] || ln -s Doc/tools tools
    '';
  });
};
```
### Suggested fix

Run sphinx-build with CWD = the doc root in `buildSphinxPhase` (cd into `$__sphinxRoot` and adjust the output dir paths), so conf.py-relative paths resolve the way upstream projects (and CPython's own Makefile) expect. Additionally worth reporting to CPython: path-valued Sphinx options (e.g. `html_static_path`) are resolved relative to confdir, so a CWD-relative `html_search_scorer` is surprising and fragile for downstream packagers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607229
