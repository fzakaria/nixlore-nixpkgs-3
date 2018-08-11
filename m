From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nix-repl: Remove"
Date: Sat, 11 Aug 2018 14:53:50 +0000
Message-ID: <44903.patch.5f5ae2b998a8@nixpkgs.nixlore.dev>
In-Reply-To: <44903@nixpkgs.nixlore.dev>
References: <44903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44903/commits/5f5ae2b998a8a113287369081d3d47b8011fff67
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 490ca6aa8ae89d0639e1e148774c3cd426fc699a.

The minimum required Nix version for nixpkgs is still only 1.11, which
means we can't expect people to have `nix repl` available. Removing
nix-repl therefore removes potentially the only nix-repl available to
some people.
---
 .../package-management/nix-repl/default.nix   | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/tools/package-management/nix-repl/default.nix

diff --git a/pkgs/tools/package-management/nix-repl/default.nix b/pkgs/tools/package-management/nix-repl/default.nix
new file mode 100644
index 000000000000..9fe6ec6e291b
--- /dev/null
+++ b/pkgs/tools/package-management/nix-repl/default.nix
@@ -0,0 +1,36 @@
+{ lib, stdenv, fetchFromGitHub, nix, readline }:
+
+let rev = "a1ea85e92b067a0a42354a28355c633eac7be65c"; in
+
+stdenv.mkDerivation {
+  name = "nix-repl-${lib.getVersion nix}-2016-02-28";
+
+  src = fetchFromGitHub {
+    owner = "edolstra";
+    repo = "nix-repl";
+    inherit rev;
+    sha256 = "0rf9711day64lgg6g6yqc5709x4sgj137zpqyn019k764i7m2xs8";
+  };
+
+  buildInputs = [ nix readline ];
+
+  dontBuild = true;
+
+  # FIXME: unfortunate cut&paste.
+  installPhase = ''
+    mkdir -p $out/bin
+    $CXX -O3 -Wall -std=c++0x \
+      -o $out/bin/nix-repl nix-repl.cc \
+      -I${nix.dev}/include/nix \
+      -lnixformat -lnixutil -lnixstore -lnixexpr -lnixmain -lreadline -lgc \
+      -DNIX_VERSION=\"${(builtins.parseDrvName nix.name).version}\"
+  '';
+
+  meta = {
+    homepage = https://github.com/edolstra/nix-repl;
+    description = "An interactive environment for evaluating and building Nix expressions";
+    maintainers = [ lib.maintainers.eelco ];
+    license = lib.licenses.gpl3;
+    platforms = nix.meta.platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c29238170a49..5fb0b1e7b542 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21423,6 +21423,8 @@ with pkgs;
 
   nix-top = callPackage ../tools/package-management/nix-top { };
 
+  nix-repl = callPackage ../tools/package-management/nix-repl { nix = nix1; };
+
   nix-review = callPackage ../tools/package-management/nix-review { };
 
   nix-serve = callPackage ../tools/package-management/nix-serve { };
