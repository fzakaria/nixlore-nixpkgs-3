From: "Euan Kemp" <euank@euank.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] k3s: update maintainers, per pr comment
Date: Sun, 05 Apr 2020 19:29:00 +0000
Message-ID: <84384.patch.617fa430d766@nixpkgs.nixlore.dev>
In-Reply-To: <84384@nixpkgs.nixlore.dev>
References: <84384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84384/commits/617fa430d7667b72ae72146226b3dbef7cede598
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/k3s/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
index c566a054d8a5..0fd581438681 100644
--- a/pkgs/applications/networking/cluster/k3s/default.nix
+++ b/pkgs/applications/networking/cluster/k3s/default.nix
@@ -34,7 +34,6 @@ let
     url = "https://kubernetes-charts.storage.googleapis.com/traefik-${traefikChartVersion}.tgz";
     sha256 = "1aqpzgjlvqhil0g3angz94zd4xbl4iq0qmpjcy5aq1xv9qciwdi9";
   };
-  pkgMaintainers = [ maintainers.euank ];
   # so, k3s is a complicated thing to package
   # This derivation attempts to avoid including any random binaries from the
   # internet. k3s-root is _mostly_ binaries built to be bundled in k3s (which
@@ -68,7 +67,7 @@ let
       description = "CNI plugins, as patched by rancher for k3s";
       license = licenses.asl20;
       homepage = https://k3s.io;
-      maintainers = pkgMaintainers;
+      maintainers = [ maintainers.euank ];
       platforms = platforms.linux;
     };
   };
@@ -137,7 +136,7 @@ let
       description = "The various binaries that get packaged into the final k3s binary.";
       license = licenses.asl20;
       homepage = https://k3s.io;
-      maintainers = pkgMaintainers;
+      maintainers = [ maintainers.euank ];
       platforms = platforms.linux;
     };
   };
@@ -192,7 +191,7 @@ let
       description = "The k3s go binary which is used by the final wrapped output below.";
       license = licenses.asl20;
       homepage = https://k3s.io;
-      maintainers = pkgMaintainers;
+      maintainers = [ maintainers.euank ];
       platforms = platforms.linux;
     };
   };
@@ -230,7 +229,7 @@ stdenv.mkDerivation rec {
       description = "A lightweight Kubernetes distribution.";
       license = licenses.asl20;
       homepage = https://k3s.io;
-      maintainers = pkgMaintainers;
+      maintainers = [ maintainers.euank ];
       platforms = platforms.linux;
     };
 }
