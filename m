From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] commonmark -> org
Date: Tue, 29 Oct 2019 12:01:00 +0000
Message-ID: <72244.patch.9b4e5cee6e32@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/9b4e5cee6e32e82da016506206c3f27c6d886e96
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/preface.chapter.md  | 52 --------------------------------------
 doc/preface.chapter.org | 56 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 56 insertions(+), 52 deletions(-)
 delete mode 100644 doc/preface.chapter.md
 create mode 100644 doc/preface.chapter.org

diff --git a/doc/preface.chapter.md b/doc/preface.chapter.md
deleted file mode 100644
index 88ca5e2e3cec..000000000000
--- a/doc/preface.chapter.md
+++ /dev/null
@@ -1,52 +0,0 @@
----
-title: Preface
-author: Frederik Rietdijk
-date: 2015-11-25
----
-
-# Preface
-
-The Nix Packages collection (Nixpkgs) is a set of thousands of packages for the
-[Nix package manager](https://nixos.org/nix/), released under a
-[permissive MIT/X11 license](https://github.com/NixOS/nixpkgs/blob/master/COPYING).
-Packages are available for several platforms, and can be used with the Nix
-package manager on most GNU/Linux distributions as well as [NixOS](https://nixos.org/nixos).
-
-This manual primarily describes how to write packages for the Nix Packages collection
-(Nixpkgs). Thus it’s mainly for packagers and developers who want to add packages to
-Nixpkgs. If you like to learn more about the Nix package manager and the Nix
-expression language, then you are kindly referred to the [Nix manual](https://nixos.org/nix/manual/).
-The NixOS distribution is documented in the [NixOS manual](https://nixos.org/nixos/manual/).
-
-## Overview of Nixpkgs
-
-Nix expressions describe how to build packages from source and are collected in
-the [nixpkgs repository](https://github.com/NixOS/nixpkgs). Also included in the
-collection are Nix expressions for
-[NixOS modules](https://nixos.org/nixos/manual/index.html#sec-writing-modules).
-With these expressions the Nix package manager can build binary packages.
-
-Packages, including the Nix packages collection, are distributed through
-[channels](https://nixos.org/nix/manual/#sec-channels). The collection is
-distributed for users of Nix on non-NixOS distributions through the channel
-`nixpkgs`. Users of NixOS generally use one of the `nixos-*` channels, e.g.
-`nixos-19.09`, which includes all packages and modules for the stable NixOS
-19.09. Stable NixOS releases are generally only given
-security updates. More up to date packages and modules are available via the
-`nixos-unstable` channel.
-
-Both `nixos-unstable` and `nixpkgs` follow the `master` branch of the Nixpkgs
-repository, although both do lag the `master` branch by generally
-[a couple of days](https://howoldis.herokuapp.com/). Updates to a channel are
-distributed as soon as all tests for that channel pass, e.g.
-[this table](https://hydra.nixos.org/job/nixpkgs/trunk/unstable#tabs-constituents)
-shows the status of tests for the `nixpkgs` channel.
-
-The tests are conducted by a cluster called [Hydra](http://nixos.org/hydra/),
-which also builds binary packages from the Nix expressions in Nixpkgs for
-`x86_64-linux`, `i686-linux` and `x86_64-darwin`.
-The binaries are made available via a [binary cache](https://cache.nixos.org).
-
-The current Nix expressions of the channels are available in the
-[`nixpkgs`](https://github.com/NixOS/nixpkgs) repository in branches
-that correspond to the channel names (e.g. `nixos-19.09-small`).
diff --git a/doc/preface.chapter.org b/doc/preface.chapter.org
new file mode 100644
index 000000000000..17105ddd71c4
--- /dev/null
+++ b/doc/preface.chapter.org
@@ -0,0 +1,56 @@
+--------------
+
+** title: Preface author: Frederik Rietdijk date: 2015-11-25
+
+* Preface
+
+The Nix Packages collection (Nixpkgs) is a set of thousands of packages
+for the [[https://nixos.org/nix/][Nix package manager]], released under
+a [[https://github.com/NixOS/nixpkgs/blob/master/COPYING][permissive
+MIT/X11 license]]. Packages are available for several platforms, and can
+be used with the Nix package manager on most GNU/Linux distributions as
+well as [[https://nixos.org/nixos][NixOS]].
+
+This manual primarily describes how to write packages for the Nix
+Packages collection (Nixpkgs). Thus it's mainly for packagers and
+developers who want to add packages to Nixpkgs. If you like to learn
+more about the Nix package manager and the Nix expression language, then
+you are kindly referred to the [[https://nixos.org/nix/manual/][Nix
+manual]]. The NixOS distribution is documented in the
+[[https://nixos.org/nixos/manual/][NixOS manual]].
+
+** Overview of Nixpkgs
+
+Nix expressions describe how to build packages from source and are
+collected in the [[https://github.com/NixOS/nixpkgs][nixpkgs
+repository]]. Also included in the collection are Nix expressions for
+[[https://nixos.org/nixos/manual/index.html#sec-writing-modules][NixOS
+modules]]. With these expressions the Nix package manager can build
+binary packages.
+
+Packages, including the Nix packages collection, are distributed through
+[[https://nixos.org/nix/manual/#sec-channels][channels]]. The collection
+is distributed for users of Nix on non-NixOS distributions through the
+channel =nixpkgs=. Users of NixOS generally use one of the =nixos-*=
+channels, e.g. =nixos-19.09=, which includes all packages and modules
+for the stable NixOS 19.09. Stable NixOS releases are generally only
+given security updates. More up to date packages and modules are
+available via the =nixos-unstable= channel.
+
+Both =nixos-unstable= and =nixpkgs= follow the =master= branch of the
+Nixpkgs repository, although both do lag the =master= branch by
+generally [[https://howoldis.herokuapp.com/][a couple of days]]. Updates
+to a channel are distributed as soon as all tests for that channel pass,
+e.g.
+[[https://hydra.nixos.org/job/nixpkgs/trunk/unstable#tabs-constituents][this
+table]] shows the status of tests for the =nixpkgs= channel.
+
+The tests are conducted by a cluster called
+[[http://nixos.org/hydra/][Hydra]], which also builds binary packages
+from the Nix expressions in Nixpkgs for =x86_64-linux=, =i686-linux= and
+=x86_64-darwin=. The binaries are made available via a
+[[https://cache.nixos.org][binary cache]].
+
+The current Nix expressions of the channels are available in the
+[[https://github.com/NixOS/nixpkgs][=nixpkgs=]] repository in branches
+that correspond to the channel names (e.g. =nixos-19.09-small=).
