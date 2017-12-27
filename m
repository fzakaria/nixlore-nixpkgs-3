From: "samdroid-apps" <samdroid-apps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] werkzeug: patch reloader to find nix wrapped python scripts
Date: Wed, 27 Dec 2017 00:30:54 +0000
Message-ID: <33094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33094
X-GitHub-Login: samdroid-apps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #33093

###### Motivation for this change

Currently, the werkzeug will crash if the entrypoint is wrapped by Nix (for example;

This commit adds a patch to fix this.  This patch is quite Nix specific; and therefore would not make sense to upstream.

An alternate way to fix this would be to stop Nix from changing the `sys.argv[0]` value when wrapping python scripts.  However, I assume that the `sys.argv[0]` reassignment happens for a reason; and it is simple to patch werkzeug.

###### How to test

This can be tested using Flask.

Create a script `main.py`:
```python3
from flask import Flask

app = Flask(__name__)

@app.route('/')
def index():
    return 'Hello World'
```
Then run it using Flask:
```
nix-env -i python3.6-Flask
FLASK_APP=main.py flask run --reloader
```
When using the old version; this will crash during startup (as descried in https://github.com/NixOS/nixpkgs/issues/33093).

When using the patch; this will run and not crash.  The reloader will as intended.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33094
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
