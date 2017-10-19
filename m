From: "other-mickk" <other-mickk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virtualenvwrapper wrapper in a Python environment
Date: Thu, 19 Oct 2017 17:27:16 +0000
Message-ID: <30586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30586
X-GitHub-Login: other-mickk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm not sure how virtualenvwrapper is meant to be used in a Python environment:

- sourcing with e.g. `source $(command -v virtualenvwrapper.sh)` (the intended usage) immediately ends the shell
- running `virtualenvwrapper.sh` directly does not set the shell commands etc. (as expected)

On a non-environment install sourcing the script behaves as expected. I believe the difference is that as part of the Python `buildEnv` process the script is wrapped as if it were a more traditional executable:

```bash
$ cat $(command -v virtualenvwrapper.sh)
#! /nix/store/h404wfcz8rzzlq8vr4z7plcijwzfci72-bash-4.4-p12/bin/bash -e
export PYTHONHOME="/nix/store/r9k7vl4g45j0vycmx99w8iypvm3646bp-python3-3.6.2-env"
export PYTHONNOUSERSITE="true"
exec "/nix/store/v2771vzbpmflbmgbf06ls8l3sf3z5wal-python3.6-virtualenvwrapper-4.3/bin/virtualenvwrapper.sh"  "${extraFlagsArray[@]}" "$@"
```

When sourced, that final `exec` ends the interactive session.

### Steps to reproduce

```bash
$ nix-shell --command bash --pure -p bashInteractive 'python3.withPackages (ps: with ps; [ virtualenvwrapper ])'
(nix)$ source $(command -v virtualenvwrapper.sh)
$ # nix-shell session ended prematurely
```

Compare with a non-environment install: `nix-shell --command bash --pure -p bashInteractive python3.pkgs.virtualenvwrapper`, which does not end the session prematurely.

## Technical details

* System: NixOS 18.03pre118082.00e56fbbee (Impala)
* Nix version: 1.11.15
* Nixpkgs version: 18.03pre118082.00e56fbbee
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30586
