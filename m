From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make `nix-env -qa` include unfree packages
Date: Wed, 07 Jan 2015 16:48:33 +0000
Message-ID: <5628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5628
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I leave to discussion whether this would promote unfree packages too much or not.

This makes `nix-env -qa` always include unfree packages. The error is still thrown on package derivation instantiation.

I had to move the check to an ugly place, as even the innermost attrmap was evaluated by `nix-env -qa`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5628
base-commit: e98a443e71cfa041bf690ed03d5b699c15875a25
