From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] Add security test cases as release blockers.
Date: Fri, 06 Nov 2015 22:10:54 +0000
Message-ID: <10851.patch.8729a7007617@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851/commits/8729a7007617f9d0ede152857797197f6741d795
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/security/default.nix | 36 ++++++++++++++++++++++++++++++++++
 pkgs/top-level/release.nix     |  4 ++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/test/security/default.nix

diff --git a/pkgs/test/security/default.nix b/pkgs/test/security/default.nix
new file mode 100644
index 000000000000..78b621dcad14
--- /dev/null
+++ b/pkgs/test/security/default.nix
@@ -0,0 +1,36 @@
+{ nixpkgs, pkgs }:
+
+with pkgs;
+
+let
+  nixCommand = name: command:
+    runCommand name { buildInputs = [ nix ]; } ''
+      datadir="${nix}/share"
+      export TEST_ROOT=$(pwd)/test-tmp
+      export NIX_BUILD_HOOK=
+      export NIX_CONF_DIR=$TEST_ROOT/etc
+      export NIX_DB_DIR=$TEST_ROOT/db
+      export NIX_LOCALSTATE_DIR=$TEST_ROOT/var
+      export NIX_LOG_DIR=$TEST_ROOT/var/log/nix
+      export NIX_MANIFESTS_DIR=$TEST_ROOT/var/nix/manifests
+      export NIX_STATE_DIR=$TEST_ROOT/var/nix
+      export NIX_STORE_DIR=$TEST_ROOT/store
+      export PAGER=cat
+      cacheDir=$TEST_ROOT/binary-cache
+      nix-store --init
+
+      cd ${nixpkgs}/pkgs/test/security
+      ${command}
+      touch $out
+    '';
+in
+
+{
+  check-quickfix = import ./check-quickfix.nix;
+  onefix-noop = nixCommand "onefix-noop" ''
+    nix-instantiate --timeout 60 ./onefix-noop.nix --eval-only
+  '';
+  abifix-noop = nixCommand "abifix-noop" ''
+    nix-instantiate --timeout 60 ./abifix-noop.nix --eval-only
+  '';
+}
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index b46b58956262..33f5f4762890 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -29,6 +29,7 @@ let
 
       manual = import ../../doc;
       lib-tests = import ../../lib/tests/release.nix { inherit nixpkgs; };
+      tests.security = import ../../pkgs/test/security { inherit nixpkgs pkgs; };
 
       unstable = pkgs.releaseTools.aggregate
         { name = "nixpkgs-${jobs.tarball.version}";
@@ -38,6 +39,9 @@ let
               jobs.metrics
               jobs.manual
               jobs.lib-tests
+              jobs.tests.security.check-quickfix
+              jobs.tests.security.onefix-noop
+              jobs.tests.security.abifix-noop
               jobs.stdenv.x86_64-linux
               jobs.stdenv.i686-linux
               jobs.stdenv.x86_64-darwin
