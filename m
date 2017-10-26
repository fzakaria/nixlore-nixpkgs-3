From: "Felix Dietze" <felix@beerleader.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Packaging cope
Date: Thu, 26 Oct 2017 12:04:36 +0000
Message-ID: <30824.patch.e125c660df60@nixpkgs.nixlore.dev>
In-Reply-To: <30824@nixpkgs.nixlore.dev>
References: <30824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30824/commits/e125c660df601ccbf510a978ea481c103e6b9de4
X-GitHub-Login: fdietze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/cope/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 pkgs/top-level/perl-packages.nix        | 18 ++++++++++++++++++
 3 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/misc/cope/default.nix

diff --git a/pkgs/applications/misc/cope/default.nix b/pkgs/applications/misc/cope/default.nix
new file mode 100644
index 000000000000..41ade012c3f9
--- /dev/null
+++ b/pkgs/applications/misc/cope/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchFromGitHub, buildPerlPackage, perlPackages }:
+
+buildPerlPackage rec {
+    name = "cope";
+    src = fetchFromGitHub {
+      repo = "cope";
+      owner = "lotrfan";
+      rev = "0dc82a939a9498ff80caf472841c279dfe03efae";
+      sha256 = "11haq6lrjxais7jb788296yrzkg3hshqr7bvs80sb7cqrvlgcjsf";
+      # owner = "nichivo";
+      # rev = "4f458b7c39b6eb819e078871d75703fae4a19056";
+      # sha256 = "1273qf4pd0qf77f26n9paiwf3jvbpl5cswybhn8066gnwwfq5yqh";
+    };
+
+    meta = with stdenv.lib; {
+      description = "A colourful wrapper for terminal programs.";
+      # license = licenses.mit;
+      # maintainers = [ maintainers.afldcr ];
+      platforms = platforms.unix;
+    };
+
+    propagatedBuildInputs = with perlPackages; [EnvPath FileShareDir IOTty IOStty ListMoreUtils RegexpCommon RegexpIPv6];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e5cfa303beee..543bd7dd57d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19017,6 +19017,8 @@ with pkgs;
 
   colort = callPackage ../applications/misc/colort { };
 
+  cope = callPackage ../applications/misc/cope { };
+
   terminal-parrot = callPackage ../applications/misc/terminal-parrot { };
 
   e17gtk = callPackage ../misc/themes/e17gtk { };
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 0cd34e1a2f5f..789bf6669192 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -7308,6 +7308,24 @@ let self = _self // overrides; _self = with self; {
   };
 
 
+  IOStty = buildPerlPackage rec {
+    name = "IO-Stty-0.03";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/T/TO/TODDR/${name}.tar.gz";
+      sha256 = "0llih2ywi693k5jqn855xflxanjmnssh1x31jwxd52ayp26m4ab9";
+    };
+    preConfigure = ''
+      touch Makefile.PL
+    '';
+    propagatedBuildInputs = [ ModuleBuild ];
+
+    buildPhase = "perl Build.PL --install_base=$out; ./Build build";
+    installPhase = "./Build install";
+
+    doCheck = false; /* there are no tests */
+    # installTargets = "install";
+  };
+
   IPCRun = buildPerlPackage {
     name = "IPC-Run-0.92";
     src = fetchurl {
