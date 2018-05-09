From: "f--t" <f--t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: path collision between .pytest_cache
Date: Wed, 09 May 2018 22:39:20 +0000
Message-ID: <40259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40259
X-GitHub-Login: f--t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
pytest artifacts cause path collision, which perhaps don't need to be in the store at all such as ```.pytest_cache```
e.g.
```
collision between `/nix/store/h01wwkl5ljqkj9yh2gjchr82a8ghm6zq-python3.6-traitlets-4.3.2/.pytest_cache/v/cache/nodeids' and `/nix/store/xxzn78g3wcml73zf3y588v4ln51xcz52-python3.6-et_xmlfile-1.0.1/.pytest_cache/v/cache/nodeids'
```

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.7, NixOS, 18.09pre139319.1d9330d63a5 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos"`
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40259
