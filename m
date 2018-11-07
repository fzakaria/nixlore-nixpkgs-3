From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pywal requires python2 for gtk
Date: Wed, 07 Nov 2018 21:48:40 +0000
Message-ID: <49890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49890
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps to reproduce
Use the "pywal" package with `wal` without "python2" installed.

## Technical details
In "nixpkgs/pkgs/tools/graphics/pywal/default.nix" has python3 defined but python2 is needed for gtk theming to work properly.
This is because python3 does not include `send_clientmessage_toall()` which is included in python2.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49890
