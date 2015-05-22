From: "thinkpad20" <thinkpad20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add makeWrapperArgs argument to buildPythonPackage
Date: Fri, 22 May 2015 04:43:15 +0000
Message-ID: <7936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7936
X-GitHub-Login: thinkpad20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does two primary things:
1. Better documentation of `wrap.sh`. Hopefully as nix moves forward these bash incantations will start to get documented so that contributors aren't as confused as I was :grimacing:
2. Adds ability to add arbitrary environment variables to be stored in the wrapping script. Rather than just `PATH` and `PYTHONPATH`, you can specify any environment variable. This is especially useful when a package will read some environment variables (e.g. configuration) at runtime, and you want to be sure it will read the right ones.

Example:
``` nix
with import <nixpkgs> {};

buildPythonPackage {
  name = "foo-0.1.0";
  src = ./.;
  setEnvVars = ["NUM_WORKERS" "CONFIG_FILE_PATH"];
  NUM_WORKERS = "4";
  CONFIG_FILE_PATH = "./config/cfg.json";
}
```
Then assuming that the setup.py for `foo` builds some executable, the derivation will produce a wrapped executable with something like
``` bash
export PYTHONPATH=/nix/store/....
export PATH=/nix/store/.....
export NUM_WORKERS=4
export CONFIG_FILE_PATH=./config/cfg.json
exec /nix/store/.../bin/.foo-wrapped "${extraFlagsArray[@]}" "$@"
```
@domenkozar @chaoflow

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7936
base-commit: ee1f140d402c1647069ae996ccc176255c10bc23
