From: "frontsideair" <frontsideair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Link node_modules/.bin when installing node package
Date: Fri, 05 Aug 2016 13:32:11 +0000
Message-ID: <17535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17535
X-GitHub-Login: frontsideair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After building a node package, generated directory is linked under parent's `node_modules`. This is good enough for most packages, but some packages generate executables and they are traditionally linked to `node_modules/.bin` directory. npm itself uses this directory to look up executables to run scripts defined in `package.json`.
### Steps to reproduce
- Define a node package in `default.nix`
- Open `nix-shell`
- Run `npm run <script-name>`
## Technical details
- System: NixOS 16.09pre-git (Flounder)
- Nix version: 1.11.2
- Nixpkgs version: 16.03.1073.73e28bc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17535
