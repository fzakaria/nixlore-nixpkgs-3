From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] commonmark -> org
Date: Tue, 29 Oct 2019 12:01:04 +0000
Message-ID: <72244.patch.32b842bacd76@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/32b842bacd764fd95bce35927bab39593666919e
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/README.md  | 24 -----------------------
 pkgs/development/compilers/elm/README.org | 23 ++++++++++++++++++++++
 2 files changed, 23 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/development/compilers/elm/README.md
 create mode 100644 pkgs/development/compilers/elm/README.org

diff --git a/pkgs/development/compilers/elm/README.md b/pkgs/development/compilers/elm/README.md
deleted file mode 100644
index f0254d0f9547..000000000000
--- a/pkgs/development/compilers/elm/README.md
+++ /dev/null
@@ -1,24 +0,0 @@
-# To update Elm:
-
-Modify revision in ./update.sh and run it
-
-# Notes about the build process:
-
-The elm binary embeds a piece of pre-compiled elm code, used by 'elm
-reactor'. This means that the build process for 'elm' effectively
-executes 'elm make'. that in turn expects to retrieve the elm
-dependencies of that code (elm/core, etc.) from
-package.elm-lang.org, as well as a cached bit of metadata
-(versions.dat).
-
-The makeDotElm function lets us retrieve these dependencies in the
-standard nix way. we have to copy them in (rather than symlink) and
-make them writable because the elm compiler writes other .dat files
-alongside the source code. versions.dat was produced during an
-impure build of this same code; the build complains that it can't
-update this cache, but continues past that warning.
-
-Finally, we set ELM_HOME to point to these pre-fetched artifacts so
-that the default of ~/.elm isn't used.
-
-More: https://blog.hercules-ci.com/elm/2019/01/03/elm2nix-0.1/
diff --git a/pkgs/development/compilers/elm/README.org b/pkgs/development/compilers/elm/README.org
new file mode 100644
index 000000000000..6461ba39d35d
--- /dev/null
+++ b/pkgs/development/compilers/elm/README.org
@@ -0,0 +1,23 @@
+* To update Elm:
+
+Modify revision in ./update.sh and run it
+
+* Notes about the build process:
+
+The elm binary embeds a piece of pre-compiled elm code, used by 'elm
+reactor'. This means that the build process for 'elm' effectively
+executes 'elm make'. that in turn expects to retrieve the elm
+dependencies of that code (elm/core, etc.) from package.elm-lang.org, as
+well as a cached bit of metadata (versions.dat).
+
+The makeDotElm function lets us retrieve these dependencies in the
+standard nix way. we have to copy them in (rather than symlink) and make
+them writable because the elm compiler writes other .dat files alongside
+the source code. versions.dat was produced during an impure build of
+this same code; the build complains that it can't update this cache, but
+continues past that warning.
+
+Finally, we set ELM_HOME to point to these pre-fetched artifacts so that
+the default of ~/.elm isn't used.
+
+More: https://blog.hercules-ci.com/elm/2019/01/03/elm2nix-0.1/
