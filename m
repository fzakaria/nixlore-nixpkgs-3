From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] release-staging: a release set for the staging branch
Date: Mon, 16 Jul 2018 16:07:38 +0000
Message-ID: <43618.patch.0a77f5598895@nixpkgs.nixlore.dev>
In-Reply-To: <43618@nixpkgs.nixlore.dev>
References: <43618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43618/commits/0a77f559889562da377ec46a7e1c7f84cd35dd31
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new `staging-next` branch tests all the packages that were tested on
the previous `staging` branch. The `staging` branch will be reduced in
size, and for that the following release set is created.
---
 pkgs/top-level/release-staging.nix | 71 ++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/top-level/release-staging.nix

diff --git a/pkgs/top-level/release-staging.nix b/pkgs/top-level/release-staging.nix
new file mode 100644
index 000000000000..d090408882ce
--- /dev/null
+++ b/pkgs/top-level/release-staging.nix
@@ -0,0 +1,71 @@
+/*
+A release file that builds few packages.
+
+The aim is to test the `staging` branch before it is merged into `staging-next` at which points more builds are run.
+
+*/
+
+
+{ nixpkgs ? { outPath = (import ../../lib).cleanSource ../..; revCount = 1234; shortRev = "abcdef"; }
+, supportedSystems ? [ "x86_64-linux" "x86_64-darwin" ]
+}:
+
+with import ./release-lib.nix { inherit supportedSystems; };
+
+
+(import ./release-small.nix {inherit nixpkgs; inherit supportedSystems;}) // (mapTestOn (rec {
+
+  # Some tools
+  diffoscope = all;
+  emacs = all;
+  git = all;
+  nox = all;
+  vim = all;
+
+  llvm = all;
+
+  linuxPackages.kernel = linux;
+
+  ## Package sets - Here a certain package is chosen simply to test the package set logic
+
+  # Erlang
+  erlang = all;
+
+  # Gnome 3
+  gnome3.gnome-system-monitor = linux;
+
+  # Go
+  go = all;
+
+  # Haskell
+  ghc = all;
+  pandoc = all;
+
+  # KDE
+  systemsettings = linux;
+
+  # Perl
+  exiftool = all;
+
+  # Python
+  python2Packages.pytest = all;
+  python3Packages.pytest = all;
+
+  # Node
+  npm2nix = all;
+
+  # Rust
+  cargo = all;
+
+  # Ocaml
+  unison = all;
+
+  # Ruby
+  bundix = all;
+  bundler = all;
+  ruby = all;
+
+  # Qt5
+  calibre = all;
+
+}))
