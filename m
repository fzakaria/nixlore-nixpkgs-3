From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetch-cargo-deps: sh -> bash
Date: Mon, 28 Sep 2015 22:22:30 +0000
Message-ID: <10123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10123
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetch-cargo-deps` actually uses `bash` features, and should invoke `bash` instead.

I noticed this while using a nix-daemon on a Debian system and noticing a non-reproducible build failure since `fetch-cargo-deps` is run from within nix rather than as part of the build process, and so `/bin/sh` was not rewritten to a nix `/bin/sh`. On Debian `/bin/sh` points to `dash`, which does not have full `bash` compatibility.

While we should probably find a way to make it use `/bin/sh` from nix rather than the system one, it should at a minimum be using `bash` since it uses `bash` only features.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10123
base-commit: e916273209560b302ab231606babf5ce1c481f08
