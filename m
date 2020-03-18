From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deprecated child options appear in manual when renaming submodule
Date: Wed, 18 Mar 2020 16:51:17 +0000
Message-ID: <82862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82862
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When renaming a submodule, the `mkRenamedOptionModule` makes the child options reappear in the docs at the old location.
This did not happen before https://github.com/NixOS/nixpkgs/pull/78135 (ping @Infinisil)

I've encountered the problem in the arion docs when [upgrading](https://github.com/hercules-ci/arion/pull/94/files) its tooling to nixpkgs 20.03. The move is `docker-compose.services` -> `services`. The regression makes the docs start with a mountain of legacy options comprising just under half of all options.
Reverting https://github.com/NixOS/nixpkgs/pull/78135 fixes the problem.

**To Reproduce**
Steps to reproduce the behavior:
1. Have an option `legacy.services.<name>.enable`
2. Move `legacy.services` to `services`
3. `legacy.services.<name>.enable` is in the docs, despite `legacy.services.visible = false`

**Expected behavior**

The option docs should have at most one entry per renamed option. Any suboptions should be omitted.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixosOptionDoc
# a list of nixos modules affected by the problem
module: system.build.manual
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82862
