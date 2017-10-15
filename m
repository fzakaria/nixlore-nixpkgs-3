From: "James Thompson" <james@doctrly.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl: init at v1.8.1
Date: Sun, 15 Oct 2017 21:13:08 +0000
Message-ID: <30450.patch.9059d1229b02@nixpkgs.nixlore.dev>
In-Reply-To: <30450@nixpkgs.nixlore.dev>
References: <30450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30450/commits/9059d1229b02118a9359ae9f18a5004ba5e1439f
X-GitHub-Login: jamesthompson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kubectl is needed to administer kubernetes clusters from the command line.

For google cloud users, it isn't installable through the google-cloud-sdk
derivation - this pulls the precompiled binary and installs it.

As far as I can tell there is no hosted tarball archive for this binary, hence
this binary install approach.
---
 lib/maintainers.nix                  |  1 +
 pkgs/tools/admin/kubectl/default.nix | 41 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 3 files changed, 44 insertions(+)
 create mode 100644 pkgs/tools/admin/kubectl/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 3116336db902..9049cfeda55d 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -272,6 +272,7 @@
   ivan-tkatchev = "Ivan Tkatchev <tkatchev@gmail.com>";
   j-keck = "Jürgen Keck <jhyphenkeck@gmail.com>";
   jagajaga = "Arseniy Seroka <ars.seroka@gmail.com>";
+  jamesthompson = "James Thompson <jamesthompsonoxford@gmail.com>";
   jammerful = "jammerful <jammerful@gmail.com>";
   jansol = "Jan Solanti <jan.solanti@paivola.fi>";
   javaguirre = "Javier Aguirre <contacto@javaguirre.net>";
diff --git a/pkgs/tools/admin/kubectl/default.nix b/pkgs/tools/admin/kubectl/default.nix
new file mode 100644
index 000000000000..75ddefac0c4f
--- /dev/null
+++ b/pkgs/tools/admin/kubectl/default.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+
+  name = "kubectl";
+
+  version = "v1.8.1";
+
+  src =
+    if stdenv.system == "x86_64-darwin" then
+      fetchurl {
+        url = "https://storage.googleapis.com/kubernetes-release/release/${version}/bin/darwin/amd64/kubectl";
+        sha256 = "034g4j0vnqcw1ln6cnj2hy5sbnk0d7f11ayxv8j2al72czgbi3z7";
+      }
+    else
+      fetchurl {
+        url = "https://storage.googleapis.com/kubernetes-release/release/${version}/bin/linux/amd64/kubectl";
+        sha256 = "1bdgsqbmcacrj56x2p6qkqghsrr3hpb64hr54vyi13smisvpv9g5";
+      };
+
+  phases = [ "installPhase" "postInstall" ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $src $out/bin/kubectl
+  '';
+
+  postInstall = ''
+    chmod +x $out/bin/kubectl
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Kubernetes command line tool";
+    longDescription = "The kubernetes command line tool. This package has the program: kubectl";
+    license = licenses.asl20;
+    homepage = "https://kubernetes.io/docs/user-guide/kubectl";
+    maintainers = with maintainers; [ jthompson ];
+    platforms = with platforms; linux ++ darwin;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d70d61113b7..810ae26f51fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7330,6 +7330,8 @@ with pkgs;
 
   kcov = callPackage ../development/tools/analysis/kcov { };
 
+  kubectl = callPackage ../tools/admin/kubectl { };
+
   kube-aws = callPackage ../development/tools/kube-aws { };
 
   lcov = callPackage ../development/tools/analysis/lcov { };
