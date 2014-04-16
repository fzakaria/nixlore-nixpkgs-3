From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bitcoin: Update from 0.8.6 -> 0.9.1
Date: Wed, 16 Apr 2014 03:33:05 +0000
Message-ID: <2287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2287
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- The download URL seems to have changed
- The source tarball is now actually inside the downloaded tarball
- The build system changed from qmake to autotools
- Added new dependencies
- Bitcoin now requires db48 during ./configure in order to keep wallet compatibility between systems. nixpkgs was using db53 before, so **I'm not sure what effect this will have on bitcoin wallets of existing Nix systems... they may even become unreadable**
- Fixed boost detection in ./configure by providing direct path to derivation
- I also had to fix a bug in qrencode which caused a build failure in bitcoin, see bitcoin/bitcoin#3307 for details
- Enabled tests
- Worked around one of the tests needing to write to $HOME (which fails in chroot builds)
- Enabled parallel building

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2287
base-commit: e572b5c10444b7bb5339260359349e1069df486d
