From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv substitute: avoid using a temporary file
Date: Sun, 11 Jan 2015 19:23:02 +0000
Message-ID: <5714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5714
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- IMO using a temporary is not needed here (anymore),
- temporary at that location can cause a problem (in a specific case):
  for example, when using the substituteAll function from nixpkgs
  on a single file directly under /nix/store/ (or ./foo-file),
  the stdenv's substitute tries to create a temporary directly under
  /nix/store, which causes problems on chrooted darwin
  (according to @copumpkin earlier today on IRC)

Any thoughts? @edolstra or others?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5714
base-commit: 71c3c1963899e0bc6e18e32a7191670993c3e583
