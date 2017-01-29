From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: (Optionally) Disable PaX SOFTMODE and PT_PAX
Date: Sun, 29 Jan 2017 09:12:42 +0000
Message-ID: <22253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22253
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In our grsecurity configuration, we currently enable `SOFTMODE` for PaX, which according to [the Gentoo Hardened wiki](https://wiki.gentoo.org/wiki/Hardened/PaX_Quickstart), means that "PaX protection will not be enforced by default for those features which can be turned on or off at runtime". Is there a good reason for this to be enabled? Should we at least allow users to disable it via a `config.grsecurity.softmode` flag or something similar?

More generally, perhaps we could allow users to specifically override individual options?

Relevant code is [here](https://github.com/NixOS/nixpkgs/blob/d918c80e133d00693973fb15ae12b6fd0b2d7a5c/pkgs/os-specific/linux/kernel/grsecurity-nixos-config.nix#L20).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22253
