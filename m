From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fixes.
Date: Wed, 06 Dec 2017 08:19:17 +0000
Message-ID: <32376.patch.bd8ea0697cbf@nixpkgs.nixlore.dev>
In-Reply-To: <32376@nixpkgs.nixlore.dev>
References: <32376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32376/commits/bd8ea0697cbf1245c2392e96b90d5f0ee414885f
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-4.11-kfd.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-4.11-kfd.nix b/pkgs/os-specific/linux/kernel/linux-4.11-kfd.nix
index 270e5d5d4bcf..e2fec37b444c 100644
--- a/pkgs/os-specific/linux/kernel/linux-4.11-kfd.nix
+++ b/pkgs/os-specific/linux/kernel/linux-4.11-kfd.nix
@@ -1,4 +1,4 @@
-{ stdenv, hostPlatform, fetchgit, perl, buildLinux, ... } @ args:
+{ stdenv, hostPlatform, fetchFromGitHub, perl, buildLinux, ... } @ args:
 
 let
   ver = "4.11.0";
@@ -6,11 +6,14 @@ let
 in
 import ./generic.nix (args // rec {
   version = "${ver}-${revision}";
+  modDirVersion = "${ver}";
   extraMeta.branch = "4.11";
 
-  src = fetchgit {
-    url = "https://github.com/RadeonOpenCompute/ROCK-Kernel-Driver.git";
+  src = fetchFromGitHub {
+    owner = "RadeonOpenCompute";
+    repo = "ROCK-Kernel-Driver";
+    # url = "https://github.com/RadeonOpenCompute/ROCK-Kernel-Driver.git";
     rev = "roc-1.6.x";
-    sha256 = "0fwnmba25ww5q4asfz3mqdmbrhfdfgid388701h4xy20pwpjndsy";
+    sha256 = "1gl883j1lzysvh4qnls75k72x2g4kzmx36rm5d6zfknk3mrk2b4d";
   };
 } // (args.argsOverride or {}))
