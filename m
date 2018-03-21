From: "Spencer Baugh" <sbaugh@catern.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add support code for usage of submodules in nixpkgs
Date: Wed, 21 Mar 2018 04:06:36 +0000
Message-ID: <37527.patch.ca040e2e19c9@nixpkgs.nixlore.dev>
In-Reply-To: <37527@nixpkgs.nixlore.dev>
References: <37527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37527/commits/ca040e2e19c96dd2f3fc743d36a084d4dd977efe
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1 Description
=============

  This is an exploratory pull request to examine one possible future for
  a project like nixpkgs.

  These changes add support to nixpkgs for using git submodules in the
  nixpkgs git repository to find sources for derivations.  This uses
  builtins.fetchgit to remove the need to specify a sha256, while still
  maintaining complete reproducibility.

  To demonstrate these changes, two submodules are added, and the
  corresponding two packages are updated to use those two submodules for
  their sources.

  To keep things simple, most of the git-interaction is currently
  implemented in a simple Python script, not in Nix expressions; thus
  you must run `./prepare_sources.py > sources.json' in the root of the
  Nixpkgs repository whenever you init or deinit a submodule.  This
  limitation can be removed with additional work by porting that Python
  code to Nix expressions.

2 Motivation and purpose
========================

  First off, the most pedestrian benefit.  Representing the source
  version as a submodule makes it easier to update the version of
  sources used in Nixpkgs.  Just `git pull' in the submodule, `git add'
  in Nixpkgs, and commit, and you're done.  It's equally easy to update
  to a new tag; just `git fetch && git checkout' instead of `git pull'.
  In either case, there's no need to edit any Nix expression.

  Beyond that, this simple change enables an extremely powerful new
  workflow for open source software developers.

  If I wish to make a change to some software, I just initialize the
  corresponding submodule in nixpkgs, and start hacking:
  ,----
  | git submodule init sources/tools/system/supervise
  | cd sources/tools/system/supervise
  | vi foo.c # hack hack hack
  `----

  Any changes in the now-initialized submodule will be automatically
  picked up when I next build:
  ,----
  | nix-build ~/my-nixpkgs -A supervise
  `----

  If I have committer privileges to the project, pushing my changes then
  as easy as `git push' in the submodule.  If I don't have commit
  privileges, I can just go through the project's normal contribution
  workflow; with Github, that would be as easy as `hub fork && hub
  pull-request'.

  In either case, to add my change to nixpkgs, all I have to do is `git
  add' the now-changed submodule, commit, and push:
  ,----
  | git add sources/tools/system/supervise
  | git commit -m "supervise: update from blah to blah"
  | git push
  `----

  This is already a huge win on its own.  But it's what happens when I'm
  working on multiple pieces of software at once that really makes this
  transformative.

  I can check out any number of different projects with arbitrary
  dependency relationships, and it's easy as `nix-build -A somepkg' to
  automatically rebuild the tree with all my changes.

  If, for example, I'm working on a project written in Python packaged
  in nixpkgs, and I see an issue in CPython that I should fix, I just
  open up the CPython submodule, fix the issue, and my project
  immediately benefits.  If I didn't quite fix the problem, I can easily
  keep iterating, tweaking my own project and CPython simultaneously.

  It's likewise just as easy to distribute in-progress changes to
  multiple projects.  I commit my in-progress changes and push it to my
  nixpkgs fork.  Then if someone clones my nixpkgs fork, they can
  immediately start working on the same changed codebases with the same
  changes.  (This can be made incredibly simple with some tooling that
  uses techniques such as on-demand creation of an "[omega repo]".)

  I suspect there are numerous other advantages as well which are not
  yet obvious, and that making common operations so much cheaper may
  unlock a radically different way of working on open source.

[omega repo] https://github.com/twosigma/git-meta/wiki/The-Omega-Repo

3 Conclusion
============

  I think this way of organizing projects would be a truly
  transformative way to organize software development, and it would be a
  major incentive for using Nix as the backbone of a software project.
  In a certain way, this would position Nixpkgs as an "open source
  monorepo", a place where cross-project integration work could be done
  with ease, without any of the scaling issues of traditional monorepos.

  Of course, tying Nixpkgs so deeply to Git may be undesirable, though
  it wouldn't prevent us from doing anything we currently do.  There are
  some practical downsides as well; git submodules can be tricky to work
  with, though there are [projects] attempting to make them easier to
  use.  `builtins.fetchgit' currently has some scaling problems with its
  git cache, which may make it difficult to do something like this
  before the issues are fixed.

  Nevertheless, for projects other than Nixpkgs, such as separate
  Nixpkgs overlays for a few related packages, I think this kind of
  organization makes a lot of sense.  It would be nice to see some
  projects openly experiment with a submodule-based Nixpkgs overlay.

  What do you think?

[projects] https://github.com/twosigma/git-meta
---
 pkgs/build-support/fetchsubmodule/default.nix | 12 ++++++
 pkgs/top-level/all-packages.nix               |  2 +
 prepare_sources.py                            | 41 +++++++++++++++++++
 3 files changed, 55 insertions(+)
 create mode 100644 pkgs/build-support/fetchsubmodule/default.nix
 create mode 100755 prepare_sources.py

diff --git a/pkgs/build-support/fetchsubmodule/default.nix b/pkgs/build-support/fetchsubmodule/default.nix
new file mode 100644
index 000000000000..4ed035c909c0
--- /dev/null
+++ b/pkgs/build-support/fetchsubmodule/default.nix
@@ -0,0 +1,12 @@
+{ path # the root of nixpkgs
+}: let
+  # rather than figuring out how to read this information from Nix, I just use the prepare_sources.
+  sources = builtins.fromJSON (builtins.readFile (path + "/sources.json"));
+in
+relpath:
+let
+  submodule = sources."sources/${relpath}";
+in
+if submodule.initialized
+then builtins.fetchGit submodule.path
+else builtins.fetchGit { url = submodule.url; rev = submodule.hash; }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d5c017f8d93a..b1cf72ba719c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -176,6 +176,8 @@ with pkgs;
 
   fetchgitLocal = callPackage ../build-support/fetchgitlocal { };
 
+  fetchsubmodule = callPackage ../build-support/fetchsubmodule { };
+
   fetchmtn = callPackage ../build-support/fetchmtn (config.fetchmtn or {});
 
   fetchMavenArtifact = callPackage ../build-support/fetchmavenartifact { };
diff --git a/prepare_sources.py b/prepare_sources.py
new file mode 100755
index 000000000000..6352132bccd8
--- /dev/null
+++ b/prepare_sources.py
@@ -0,0 +1,41 @@
+#!/usr/bin/env python3
+import json
+import subprocess
+import os
+import re
+from pathlib import Path
+
+def main(output):
+    root = Path(os.getcwd())
+    if not (root/"maintainers/maintainer-list.nix").exists():
+        raise Exception("Must be run in the root of nixpkgs")
+    proc = subprocess.run([
+        "git", "config", "-f", root/".gitmodules", "--get-regexp", "submodule..*.url"
+    ], stdout=subprocess.PIPE, check=True)
+    # TODO this doesn't work if the name contains spaces
+    config_re = re.compile('submodule.(.*).url (.*)')
+    urls = {}
+    for config in proc.stdout.split(b'\n'):
+        if len(config) == 0:
+            continue
+        path, url = re.match(config_re, config.decode()).groups()
+        urls[path] = url
+    proc = subprocess.run(["git", "submodule", "status"], stdout=subprocess.PIPE, check=True)
+    status_re = re.compile('([ \-+U])([0-9a-f]*) ([^ ]*)')
+    result = {}
+    for status in proc.stdout.split(b'\n'):
+        if len(status) == 0:
+            continue
+        stat, hash, path = re.match(status_re, status.decode()).groups()
+        initialized = stat != "-"
+        result[path] = {
+            "initialized": initialized,
+            "hash": hash,
+            "url": urls[path],
+            "path": str(root/path),
+        }
+    json.dump(result, output)
+
+if __name__ == "__main__":
+    import sys
+    main(sys.stdout)
