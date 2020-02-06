From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustCrate: remap the current build dir to / for (more) reproducible builds
Date: Thu, 06 Feb 2020 00:07:29 +0000
Message-ID: <79299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79299
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Distributed remote builds had been haunted by a reproducibility and compiler error due to metadata in crates not lining up. The issue seems to (partially) be that the metadata in the `.rlib` files wouldn't always be the same. One impurity that was found now is the source path that is embedded in the files.

We can simply set those to `/` and have the same root path in all the crates be built. This already allowed me to have bit-by-bit reproducibility for the `brotli` crate used in the `buildRustCrate` tests.

###### Things done

@GrahamcOfBorg build rustCrateTest

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79299
base-commit: f498ceb6f2b755bafbf8d078243f4ab209224cc6
