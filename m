From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codimd: build with nodejs-8_x
Date: Sun, 07 Apr 2019 15:01:08 +0000
Message-ID: <59118.patch.5feec424de6b@nixpkgs.nixlore.dev>
In-Reply-To: <59118@nixpkgs.nixlore.dev>
References: <59118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59118/commits/5feec424de6bb9596880a778bb608f0cb5d1c570
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This diff regenerates the package sets for `codimd` and `codemirror`
using NodeJS 8 to get rid of the deprecated[1] `nodejs-6_x`.

Additionally the following issues had to be fixed during the update:

* The package `js-sequence-diagram` has been removed from the NPM
  registry and was replaced by a security holding package[2]. The
  package was published by a third-party (upstream only supports bower
  builds), so it's unclear whether the package will re-appear[3].

  As the tarballs still exist (and the hash didn't change), the package
  will be loaded manually into the build env.

* For the babel-related packages, `dontNpmInstall` will be set for
  `node2nix` installs as some of those packages bundle a
  `package-lock.json` that triggers `ENOTCACHED` errors for optional
  dependencies[4].

For now it should be sufficient to use NodeJS 8 (`codimd` v1.2.x doesn't
support NodeJS 10), in the long term we probably want to use `yarn2nix`
here with NodeJS 10. This is much rather a fix to get rid of another
NodeJS 6 dependency.

[1] `nodejs-6_x` is about to be deprecated, see #58976
[2] https://www.npmjs.com/package/js-sequence-diagrams,
    https://github.com/npm/security-holder
[3] https://github.com/bramp/js-sequence-diagrams/issues/212
[4] https://github.com/svanderburg/node2nix/issues/134
---
 .../web-apps/codimd/CodeMirror/default.nix    |    4 +-
 .../web-apps/codimd/CodeMirror/generate.sh    |    2 +-
 .../codimd/CodeMirror/node-packages.nix       |  214 +-
 .../web-apps/codimd/CodeMirror/node.nix       |    2 +-
 pkgs/servers/web-apps/codimd/default.nix      |   76 +-
 pkgs/servers/web-apps/codimd/deps.json        |    1 -
 pkgs/servers/web-apps/codimd/generate.sh      |    2 +-
 .../codimd/js-sequence-diagrams/default.nix   |   31 +
 .../servers/web-apps/codimd/node-packages.nix | 5108 ++++++++++-------
 pkgs/servers/web-apps/codimd/node.nix         |    2 +-
 10 files changed, 3104 insertions(+), 2338 deletions(-)
 create mode 100644 pkgs/servers/web-apps/codimd/js-sequence-diagrams/default.nix

[nixlore: this patch is 378895 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/codimd/CodeMirror/default.nix b/pkgs/servers/web-apps/codimd/CodeMirror/default.nix
diff --git a/pkgs/servers/web-apps/codimd/CodeMirror/generate.sh b/pkgs/servers/web-apps/codimd/CodeMirror/generate.sh
diff --git a/pkgs/servers/web-apps/codimd/CodeMirror/node-packages.nix b/pkgs/servers/web-apps/codimd/CodeMirror/node-packages.nix
diff --git a/pkgs/servers/web-apps/codimd/CodeMirror/node.nix b/pkgs/servers/web-apps/codimd/CodeMirror/node.nix
diff --git a/pkgs/servers/web-apps/codimd/default.nix b/pkgs/servers/web-apps/codimd/default.nix
diff --git a/pkgs/servers/web-apps/codimd/deps.json b/pkgs/servers/web-apps/codimd/deps.json
diff --git a/pkgs/servers/web-apps/codimd/generate.sh b/pkgs/servers/web-apps/codimd/generate.sh
diff --git a/pkgs/servers/web-apps/codimd/js-sequence-diagrams/default.nix b/pkgs/servers/web-apps/codimd/js-sequence-diagrams/default.nix
diff --git a/pkgs/servers/web-apps/codimd/node-packages.nix b/pkgs/servers/web-apps/codimd/node-packages.nix
diff --git a/pkgs/servers/web-apps/codimd/node.nix b/pkgs/servers/web-apps/codimd/node.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/5feec424de6bb9596880a778bb608f0cb5d1c570.patch
