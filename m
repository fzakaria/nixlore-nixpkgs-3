From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dl-librescore: bump nodejs version
Date: Mon, 21 Dec 2026 11:18:25 +0000
Message-ID: <605451.patch.47f36f3aafa0@nixpkgs.nixlore.dev>
In-Reply-To: <605451@nixpkgs.nixlore.dev>
References: <605451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605451/commits/47f36f3aafa01057f6bc7c9d5665d8f24b19c417
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dl/dl-librescore/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dl/dl-librescore/package.nix b/pkgs/by-name/dl/dl-librescore/package.nix
index 91f74cc22107..352fac8888d3 100644
--- a/pkgs/by-name/dl/dl-librescore/package.nix
+++ b/pkgs/by-name/dl/dl-librescore/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   lib,
   nix-update-script,
-  nodejs_22,
+  nodejs_latest,
   python3Minimal,
   stdenvNoCC,
 }:
@@ -21,11 +21,17 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-jCwySndc3ZeEoKVA9Ne2PLStyM73hDPO1vaNeVShwQ0=";
   };
 
-  nodejs = nodejs_22;
+  nodejs = nodejs_latest;
 
   npmDepsHash = "sha256-8x1WuzIaxzaEgM9hu2cCtXr4GLCE6DHt3F7lvnbcMgk=";
   npmDepsFetcherVersion = 2;
 
+  # The lockfile of the pdfkit git dependency is missing fsevents, so
+  # npm >= 11 refuses to install its dev dependencies.  They are
+  # unused because pdfkit has no prepare script and ships its sources
+  # directly.
+  forceGitDeps = true;
+
   makeCacheWritable = true;
 
   nativeBuildInputs = [
