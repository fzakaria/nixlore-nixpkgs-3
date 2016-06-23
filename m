From: "Havvy" <Havvy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: npm link fails due to read-only fs
Date: Thu, 23 Jun 2016 03:09:15 +0000
Message-ID: <16441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16441
X-GitHub-Login: Havvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The location that `npm link` tries to install symlinks into is inside of it's `/nix` installation directory which is unwritable, and thus fails. Specifically, when trying to link a package named `foo`, it tries to create a symlink at `/nix/store/<nodejs-nix-package-hash>-nodejs-<nodejs-version>/lib/node_modules/foo`.

It should try writing (and reading) to somewhere else that's actually allowed to be written to.
### Steps to reproduce

Do `npm link` inside a node.js package.

If you don't have a local node.js package:
1. Install Node.js. (`nix-env -iA nixpkgs.nodejs`)
2. Create a directory, and cd into it.
3. `npm init` to create a package.json.
4. `npm link`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16441
