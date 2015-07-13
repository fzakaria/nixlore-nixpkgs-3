From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchzip: respect the `name` argument
Date: Mon, 13 Jul 2015 12:38:48 +0000
Message-ID: <8795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8795
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this `fetchzip` breaks if `url` doesn’t end with `.zip`, even if proper `name` was given.

The proper fix is to replace `baseNameOf url` with `baseNameOf name`, but this doesn’t work currently due to NixOS/nix#574.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8795
base-commit: 34499fc65f9dc07d9c5ba6e254d061ecac0a0c81
