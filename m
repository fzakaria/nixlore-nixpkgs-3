From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pytest doesn't find xdist
Date: Wed, 15 Aug 2018 10:38:42 +0000
Message-ID: <45060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45060
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to run pytest with the xdist plugin. I have a `default.nix` file which uses `pythonPkgs.buildPythonApplication` and has `pytest_xdist` in its `propagatedBuildInputs`. When I use `nix-shell` and run `py.test`, xdist is not listed in the "plugins" section.

Compare that to `pytestcov`, which is also in my `propagatedBuildInputs` and which /is/ found by `py.test` automatically. Am I missing something?

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.62, NixOS, 18.09pre148985.4af9ee49f1e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(philipp): `"nixpkgs-18.09pre146471.d7d31fea7e7"`
 - channels(root): `"nixos-18.09pre148985.4af9ee49f1e"`
 - nixpkgs: `/home/philipp/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45060
