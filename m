From: "locnide" <locnide@alpaga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskopen: 2.0.3 -> 2.0.3-unstable-2026-05-21
Date: Fri, 18 Dec 2026 22:44:36 +0000
Message-ID: <604436.patch.8563d6c2a111@nixpkgs.nixlore.dev>
In-Reply-To: <604436@nixpkgs.nixlore.dev>
References: <604436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604436/commits/8563d6c2a111482d76624c51ee25187549ec5c02
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use taskopen 2.0.4, that has not been released or tagged.
This version of taskopen removes a dependency that broke the package.
---
 pkgs/by-name/ta/taskopen/lock.json   | 26 +++++++++++++++++++
 pkgs/by-name/ta/taskopen/package.nix | 39 +++++++++++++++++-----------
 2 files changed, 50 insertions(+), 15 deletions(-)
 create mode 100644 pkgs/by-name/ta/taskopen/lock.json

diff --git a/pkgs/by-name/ta/taskopen/lock.json b/pkgs/by-name/ta/taskopen/lock.json
new file mode 100644
index 000000000000..f193990bf762
--- /dev/null
+++ b/pkgs/by-name/ta/taskopen/lock.json
@@ -0,0 +1,26 @@
+{
+  "depends": [
+    {
+      "method": "fetchzip",
+      "path": "/nix/store/mw6qdp6rf1z9kywacki4ay69q3iww8h1-source",
+      "rev": "b078cd018ffa91bb46acff7751882a156601d47e",
+      "sha256": "00s4p1bblg8h61763k9ym9bf68qn9vhkyrmkphlhqwjjpwcfsw9k",
+      "url": "https://github.com/nitely/nim-regex/archive/b078cd018ffa91bb46acff7751882a156601d47e.tar.gz",
+      "packages": [
+        "regex"
+      ],
+      "srcDir": "src"
+    },
+    {
+      "method": "fetchzip",
+      "path": "/nix/store/vry4nvspyz2b3gmk1w7855sbcjlvjgdw-source",
+      "rev": "c8ac23555a0149b0740492a213c33fec275a5a24",
+      "sha256": "1jdc30833fl8l50zxwr9mp07i5cflc6rimsrkkllfnh5c3d2qa32",
+      "url": "https://github.com/nitely/nim-unicodedb/archive/c8ac23555a0149b0740492a213c33fec275a5a24.tar.gz",
+      "packages": [
+        "unicodedb"
+      ],
+      "srcDir": "src"
+    }
+  ]
+}
diff --git a/pkgs/by-name/ta/taskopen/package.nix b/pkgs/by-name/ta/taskopen/package.nix
index c997243311d3..41bc2c3a65b9 100644
--- a/pkgs/by-name/ta/taskopen/package.nix
+++ b/pkgs/by-name/ta/taskopen/package.nix
@@ -1,38 +1,47 @@
 {
-  lib,
-  stdenv,
+  buildNimPackage,
   fetchFromGitHub,
+  lib,
   makeWrapper,
-  which,
-  perl,
-  perlPackages,
-  buildNimPackage,
-  git,
 }:
 
 buildNimPackage (finalAttrs: {
   pname = "taskopen";
-  version = "2.0.3";
+  version = "2.0.3-unstable-2026-05-21";
 
   src = fetchFromGitHub {
     owner = "jschlatow";
     repo = "taskopen";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-0SAiSaN9V1JYnyJsWda6unqUlyXRL8y8JHXP4VNAFhM=";
+    rev = "24a49a369bdfb6cb13fa8e9f288ff4b15a3b01f3";
+    sha256 = "sha256-RSaQmyxJumyG2B7hu7l7WBPpDE9M45aKefPN6pnSEhE=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
 
-  buildPhase = ''
-    export HOME=$(pwd)
+  postPatch = ''
+    substituteInPlace taskopen.nimble --replace-fail "taskopen" "src/taskopen"
   '';
 
-  installPhase = ''
-    make PREFIX=$out install
+  # NOTE: generated with nim_lk by fixing regex and unicodedb dependencies to specific revisions.
+  #       Otherwise, it locked incorrect versions.
+  lockFile = ./lock.json;
+
+  postInstall = ''
+    make doc/man/taskopen.1.gz
+    make doc/man/taskopenrc.5.gz
+    install -Dm644 doc/man/taskopen.1.gz -t $out/share/man/man1
+    install -Dm644 doc/man/taskopenrc.5.gz -t $out/share/man/man5
+
+    mkdir -p $out/share/taskopen
+    patchShebangs scripts/
+    cp -r scripts $out/share/taskopen
+    cp -r examples $out/share/taskopen/
+
+    wrapProgram $out/bin/taskopen \
+      --prefix PATH : "$out/share/taskopen/scripts"
   '';
 
   meta = {
-    broken = true; # requires pcre support, but nim only supports pcre v1
     description = "Script for taking notes and open urls with taskwarrior";
     mainProgram = "taskopen";
     homepage = "https://github.com/ValiValpas/taskopen";
