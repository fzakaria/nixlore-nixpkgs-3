From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Delete guile-2-test.nix, grep says its dead code
Date: Thu, 27 Oct 2016 20:30:45 +0000
Message-ID: <19937.patch.f4fdec3fc0b3@nixpkgs.nixlore.dev>
In-Reply-To: <19937@nixpkgs.nixlore.dev>
References: <19937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19937/commits/f4fdec3fc0b3d9fe9a31cf79a3036a93632a77fb
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/guile-2-test.nix | 84 ---------------------------------
 1 file changed, 84 deletions(-)
 delete mode 100644 pkgs/top-level/guile-2-test.nix

diff --git a/pkgs/top-level/guile-2-test.nix b/pkgs/top-level/guile-2-test.nix
deleted file mode 100644
index 9d2fbcbef5cc..000000000000
--- a/pkgs/top-level/guile-2-test.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-/* A Hydra jobset to test Guile-using applications and libraries with the
-   Guile 2.x pre-releases.
-
-   -- ludo@gnu.org  */
-
-let
-  allPackages = import ../..;
-
-  pkgsFun = { system ? builtins.currentSystem }:
-    allPackages {
-      inherit system;
-      config.packageOverrides = pkgs: {
-        guile = pkgs.guile_2_0;
-      };
-    };
-
-  pkgs = pkgsFun {};
-
-  toJob = x: if builtins.isAttrs x then x else
-    { type = "job"; systems = x; schedulingPriority = 10; };
-
-  /* Perform a job on the given set of platforms.  The function `f' is
-     called by Hydra for each platform, and should return some job
-     to build on that platform.  `f' is passed the Nixpkgs collection
-     for the platform in question. */
-  testOn = systems: f: {system ? builtins.currentSystem}:
-    if pkgs.lib.elem system systems
-    then f (pkgsFun {inherit system;})
-    else {};
-
-  /* Map an attribute of the form `foo = [platforms...]'  to `testOn
-     [platforms...] (pkgs: pkgs.foo)'. */
-  mapTestOn = pkgs.lib.mapAttrsRecursiveCond
-    (as: !(as ? type && as.type == "job"))
-    (path: value:
-      let
-        job = toJob value;
-        getPkg = pkgs:
-          pkgs.lib.addMetaAttrs { schedulingPriority = toString job.schedulingPriority; }
-          (pkgs.lib.getAttrFromPath path pkgs);
-      in testOn job.systems getPkg);
-
-  inherit (pkgs.lib.platforms) linux darwin cygwin allBut all;
-
-in (mapTestOn {
-  /* The package list below was obtained with:
-
-     cat top-level/all-packages.nix                             \
-     | grep -B3 'guile[^=]*$'                                   \
-     | grep '^[[:blank:]]*[a-zA-Z0-9_]\+[[:blank:]]*='          \
-     | sed -es'/^[[:blank:]]*\(.\+\)[[:blank:]]*=.*$/\1= linux;/g'
-
-     with some minor edits.
-   */
-
-  guile = linux;
-
-  autogen = linux;
-  lsh = linux;
-  mailutils = linux;
-  mcron = linux;
-  texmacs = linux;
-  guileCairo = linux;
-  guileGnome = linux;
-  guile_lib = linux;
-  guileLint = linux;
-  guile_ncurses = linux;
-  gwrap = linux;
-  swig = linux;
-  gnutls = linux;
-  slibGuile = linux;
-  dico = linux;
-  trackballs = linux;
-  beast = linux;
-  elinks = linux;
-  gnucash = linux;
-  gnunet = linux;
-  snd = linux;
-  ballAndPaddle = linux;
-  drgeo = linux;
-  lilypond = linux;
-  liquidwar = linux;
-  freetalk = linux;
-})
