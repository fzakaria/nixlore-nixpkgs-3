From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rust build support: Find Cargo.lock file upwards in tree
Date: Sat, 14 Oct 2017 15:45:04 +0000
Message-ID: <30412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30412
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo, the build tool for the rust ecosystem, provides a feature named
"workspaces". In workspaces, multiple library- and binary-crates can be
bundled together in one repository/project.

The workspace functionality also provides functionality where
dependencies are built once for several crates in the workspace. Thus
the "Cargo.lock" file (as well as the ./target folder where the final
binary lives) are placed in the top-level directory of the repository,
while the `cargo build` command may be called somewhere in the working
tree.

Because of this we need to make sure that we find the `Cargo.lock` file
by not only searching the current directory but also the directories
above the `${sourceRoot}`.

This change introduces a little helper to walk up the file tree and
check for a file, starting with the current directory.

---

This is not tested at all and only a proposal. @Mic92 and I discussed what needs to be done for this to work in https://github.com/NixOS/nixpkgs/issues/29981 and this is my first proposal.
The helper function does not yet stop at `/nix/store/<dir>`, though.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30412
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
