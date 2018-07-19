From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [wip] {cc,bintools}-wrapper: handle $out/nix-support/skip-flags
Date: Thu, 19 Jul 2018 15:19:37 +0000
Message-ID: <43818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43818
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a new flag that is checked to prevent the wrappers from adding
CFLAGS & LDFLAGS. It should be used sparingly but in the case of
Haskell packages, it is necessary to avoid hitting ARG_MAX limits.
Haskell has its own way of handling deps which is done in
generic-builder.nix. Skipping the {C,LD}FLAGS is a harmless way to
reduce ARG_MAX.

Related to PR #43713.

/cc @angerman @ericson2314 @peti

This is still a work in progress. Unfortunately it is a mass-rebuild so it could take a while. I am still waiting on building the stdenv. It should accomplish the same thing as PR #43713 with the upside of avoiding the need to move the ```--libdir`` flag.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43818
base-commit: 0467e8d1f60096e11bda77065c5f99fedd5a27f6
