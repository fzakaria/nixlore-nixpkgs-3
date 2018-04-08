From: "Andrei Vladescu-Olt" <andrei@avolt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] init: lumo at 1.8
Date: Sun, 08 Apr 2018 18:33:27 +0000
Message-ID: <38619.patch.e871c2905296@nixpkgs.nixlore.dev>
In-Reply-To: <38619@nixpkgs.nixlore.dev>
References: <38619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38619/commits/e871c29052968c659c207a69eb86b126a813cbbc
X-GitHub-Login: andreivolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/clojure/lumo.nix | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/interpreters/clojure/lumo.nix

diff --git a/pkgs/development/interpreters/clojure/lumo.nix b/pkgs/development/interpreters/clojure/lumo.nix
new file mode 100644
index 000000000000..73cb392ebc36
--- /dev/null
+++ b/pkgs/development/interpreters/clojure/lumo.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchFromGitHub, boot, nodejs-8_x, yarn, python }:
+
+stdenv.mkDerivation rec {
+  name = "lumo-${version}";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "anmonteiro";
+    repo = "lumo";
+    rev = "fb97ce5086928252b8dd5b862a2d62d5e3daf825";
+    sha256 = "0ci9rgpaww558sbvxkpf69rlkc4029ih70rja9vlr9a2nsp72cqp";
+  };
+
+  nativeBuildInputs = [
+    boot
+    nodejs-8_x
+    python
+    yarn
+  ];
+
+  buildPhase = ''
+     # remove audible build notifications
+     sed -i '/notify :audible true/d' build.boot
+
+     mkdir boot_home m2_home
+
+     BOOT_HOME=boot_home BOOT_LOCAL_REPO=m2_home \
+       boot release
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp build/lumo $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/anmonteiro/lumo/;
+    description = "Fast, cross-platform, standalone ClojureScript environment";
+    maintainers = [ maintainers.andreivolt ];
+    license = licenses.epl10;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ba88fb860b70..af99bd8ac9fb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6934,6 +6934,8 @@ with pkgs;
 
   dhall = callPackage ../development/interpreters/dhall { };
 
+  lumo = callPackage ../development/interpreters/clojure/lumo.nix { };
+
   dhall-nix = haskell.lib.justStaticExecutables haskellPackages.dhall-nix;
 
   dhall-bash = haskell.lib.justStaticExecutables haskellPackages.dhall-bash;
