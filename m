From: "steshaw" <steshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "nix-review wip" fails intermittently
Date: Sat, 27 Jul 2019 08:56:50 +0000
Message-ID: <65459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65459
X-GitHub-Login: steshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The `nix-shell -p nix-review --run 'nix-review wip'`command that is used as part of the pull request process sometimes fails.


**To Reproduce**

Steps to reproduce the behavior:
1. Create a branch for your change.
2. Run  `nix-shell -p nix-review --run 'nix-review wip'.

**Expected behaviour**

I expect it not to throw an exception intermittently.

I'm new to contributing so I haven't seen the command do anything but throw an exception or seemingly run okay and exit with a 0 exit status.

**Screenshots**

![image](https://user-images.githubusercontent.com/45735/61992228-d9fbf400-b09e-11e9-9ea0-3880080eebe0.png)

Sorry, my `nix-build-dependents` scripts is simply:

```bash
#!/usr/bin/env bash

set -euo pipefail

nix-shell -p nix-review --run 'nix-review wip'
```

**Additional context**

None.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.59, NixOS, 19.03.173116.f4fcdac99fa (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173116.f4fcdac99fa"`
 - channels(steshaw): `"nixpkgs-19.09pre186574.88d9f776091"`
 - nixpkgs: `/home/steshaw/.nix-defexpr/channels/nixpkgs`

Maintainer information:

- nix-review

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65459
