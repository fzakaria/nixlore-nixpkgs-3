From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] chromium: replace update.nix with Python impl
Date: Wed, 06 Nov 2019 20:17:21 +0000
Message-ID: <72932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72932
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update.nix was a huuuuge hack, abusing checksum collisions, etc., and
was extremely difficult to read and maintain, especially because
values from update.nix were also used in the derivations themselves!

I've replaced this with an implementation in Python, which I chose for
readability.  Chromium is quite big, and we have to download three of
them, so I added some parallelism.  It could still be faster, but this
is good enough for now.

I also removed some stuff that didn't ever seem to have been used,
like i686 binary checksums (which didn't seem to exist even at the
time the script was written).  Rather than generating Nix, I chose to
generate JSON, since Python can do that in the standard library and
Nix can read it.

I also set update.py as an updateScript, so Chromium can now
automatically be updated!

Fixes #89635.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72932
base-commit: 9dd3542a27c8c8bec271e52ee35ef242e997be6a
