From: "sivertb" <sivertb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] chromium: Support building with NaCl
Date: Mon, 29 Jun 2015 15:45:21 +0000
Message-ID: <8560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8560
X-GitHub-Login: sivertb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If enableNaCl is true, the NaCl and PNaCl toolchains are downloaded and
patched to use the correct dynamic linker. It also disables stripping of
the installed binaries, as this seem to cause segfaults when trying to
run NaCl apps.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8560
base-commit: 5088f24dedd7a8905807ff7f5462020f2e5d8d78
