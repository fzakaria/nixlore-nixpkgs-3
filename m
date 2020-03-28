From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] [20.03] buildRustCrate fixes backports
Date: Sat, 28 Mar 2020 15:21:37 +0000
Message-ID: <83601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83601
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR backports a bunch of changes that have been done to buildRustCrate since the branch-off. They are (mostly) just fixing bugs. Some of which are more annoying then others.

Since none of these break compatibility with older packages or users I do think they are still good to be included.

The PRs that are included in this:
- #79299: buildRustCrate: remap the current build dir to / for (more) reproducible builds (bugfix)
- #79816: buildRustCrate: remove superfluous dependency overrides (~10x eval speedup in some cases; bugfix)
- #82155: buildRustCrate: Search for matching Cargo.toml in sub directories (feature/bugfix)
- #82404: buildRustCrate: only link build deps into build script (bugfix)
- #83481: buildRustCrate: fewer backslashes (syntax only change)
- #83379: buildRustCrate: don't sort link flags  (bugfix for an issue introduced in #82404)
- #83616: buildRustCrateTests: Fix link order test on darwin  (bugfix)
- #83488:  buildRustCrate: Add "-r" to cp to make it work under Mac OS (bugfix)

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83601
base-commit: af8edbf7c7a23d55a51ef5d4f5521451b03b1f4c
