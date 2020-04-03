From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] peertube: Enforce nodejs 10.x
Date: Fri, 03 Apr 2020 13:52:32 +0000
Message-ID: <84189.patch.12a5c923e189@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189/commits/12a5c923e1899bb9c62719d3072378fef6f942cf
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/servers/peertube/default.nix | 2 +-
 pkgs/top-level/all-packages.nix   | 4 +++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
index 8beb052b33e8..4bb0aca8a751 100644
--- a/pkgs/servers/peertube/default.nix
+++ b/pkgs/servers/peertube/default.nix
@@ -31,7 +31,7 @@ let
 
   nodeHeaders = fetchurl {
     url = "https://nodejs.org/download/release/v${nodejs.version}/node-v${nodejs.version}-headers.tar.gz";
-    sha256 = "16f20ya3ys6w5w6y6l4536f7jrgk4gz46bf71w1r1xxb26a54m32";
+    sha256 = "1df3yhlwlvai0m9kvjyknjg11hnw0kj0rnhyzbwvsfjnmr6z8r76";
   };
 
   patchedPackages = stdenv.mkDerivation (fetchedGithub ./peertube.json // rec {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 891de43f940c..10f18ccc68a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22374,7 +22374,9 @@ in
 
   peek = callPackage ../applications/video/peek { };
 
-  peertube = callPackage ../servers/peertube { };
+  peertube = callPackage ../servers/peertube {
+    nodejs = pkgs.nodejs-10_x;
+  };
 
   pflask = callPackage ../os-specific/linux/pflask {};
 
