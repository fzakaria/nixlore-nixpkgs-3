From: =?utf-8?q?=E5=AE=8B=E6=96=87=E6=AD=A6?= <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] miniupnpd: update to 1.9
Date: Tue, 30 Dec 2014 04:45:21 +0000
Message-ID: <5506.patch.f3a1aaab9aee@nixpkgs.nixlore.dev>
In-Reply-To: <5506@nixpkgs.nixlore.dev>
References: <5506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5506/commits/f3a1aaab9aee65fe9362cd13de06a712e2cdcc8a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/miniupnpd/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/miniupnpd/default.nix b/pkgs/tools/networking/miniupnpd/default.nix
index ef3db0a4a21f..a5c71c1efa5f 100644
--- a/pkgs/tools/networking/miniupnpd/default.nix
+++ b/pkgs/tools/networking/miniupnpd/default.nix
@@ -3,11 +3,11 @@
 assert stdenv.isLinux;
 
 stdenv.mkDerivation rec {
-  name = "miniupnpd-1.8.20140401";
+  name = "miniupnpd-1.9";
 
   src = fetchurl {
-    url = "http://miniupnp.free.fr/files/download.php?file=${name}.tar.gz";
-    sha256 = "1gfdbfqcw6ih830si51yzqbyymgcbwkiv9vk5dwnxs78b7xgyv88";
+    url = "http://miniupnp.free.fr/files/${name}.tar.gz";
+    sha256 = "1b52pcbs5hi8680wkn3klxgk60shpp5jripiivk7waj2lqhynxk1";
   };
 
   buildInputs = [ iptables libnfnetlink ];
