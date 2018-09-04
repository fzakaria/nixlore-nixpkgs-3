From: "Robert Schardt" <robert.schardt@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] added web-app Chordbook
Date: Tue, 04 Sep 2018 21:16:20 +0000
Message-ID: <46066.patch.ff164e81feb8@nixpkgs.nixlore.dev>
In-Reply-To: <46066@nixpkgs.nixlore.dev>
References: <46066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46066/commits/ff164e81feb8f5d3967261a319694561025c69fa
X-GitHub-Login: rschardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             |  5 ++++
 pkgs/servers/web-apps/chordbook/default.nix | 28 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 3 files changed, 35 insertions(+)
 create mode 100644 pkgs/servers/web-apps/chordbook/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6356c0c7cefe..72e143e702f7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3511,6 +3511,11 @@
     github = "rprospero";
     name = "Adam Washington";
   };
+  rschardt = {
+    email = "robert.schardt@gmx.de";
+    github = "rschardt";
+    name = "Robert Schardt";
+  };
   rszibele = {
     email = "richard@szibele.com";
     github = "rszibele";
diff --git a/pkgs/servers/web-apps/chordbook/default.nix b/pkgs/servers/web-apps/chordbook/default.nix
new file mode 100644
index 000000000000..687ec27de8a6
--- /dev/null
+++ b/pkgs/servers/web-apps/chordbook/default.nix
@@ -0,0 +1,28 @@
+### Chordbook-Package
+{ nixpkgs ? import <nixpkgs>, lib }:
+with (import <nixpkgs> { });
+
+haskell.lib.buildStackProject {
+
+  name = "Chordbook";
+
+  src = fetchFromGitLab {
+    owner = "bob-project";	
+    repo = "Chordbook";
+    rev = "1baf136ddc248011145c7709ffbed046f506e5fd";
+    sha256 = "02xqfwnzqby1sjbxwx5hm4lx6l94pjd99fzazszfcc4hayk96bk7";
+  };                                                                                              
+
+  buildInputs = [ 
+    postgresql100 
+    zlib
+    ghc
+  ];
+
+  meta = with lib; {
+    homepage = https://gitlab.com/bob-project/Chordbook;
+    description = "a digital chordbook for memorizing chords";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ rschardt ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c8ff605bbd09..32bdcf4462e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -647,6 +647,8 @@ with pkgs;
 
   chkcrontab = callPackage ../tools/admin/chkcrontab { };
 
+  chordbook = callPackage ../servers/web-apps/chordbook { };
+
   djmount = callPackage ../tools/filesystems/djmount { };
 
   dgsh = callPackage ../shells/dgsh { };
