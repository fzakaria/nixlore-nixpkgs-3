From: "Tristan Helmich (omniIT)" <tristan.helmich@omniit.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bettercap: 2.11 -> 2.24
Date: Wed, 08 May 2019 16:32:57 +0000
Message-ID: <61154.patch.e5649ebcc53d@nixpkgs.nixlore.dev>
In-Reply-To: <61154@nixpkgs.nixlore.dev>
References: <61154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61154/commits/e5649ebcc53dafd78c43937449591b99b4970d76
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/bettercap/default.nix |  8 ++++----
 pkgs/tools/security/bettercap/deps.nix    | 20 +++++++++++++++++++-
 2 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/security/bettercap/default.nix b/pkgs/tools/security/bettercap/default.nix
index f7e09d54de16..e09a8a56943e 100644
--- a/pkgs/tools/security/bettercap/default.nix
+++ b/pkgs/tools/security/bettercap/default.nix
@@ -1,8 +1,8 @@
-{ stdenv, buildGoPackage, fetchFromGitHub, pkgconfig, libpcap, libnfnetlink, libnetfilter_queue }:
+{ stdenv, buildGoPackage, fetchFromGitHub, pkgconfig, libpcap, libusb1, libnfnetlink, libnetfilter_queue }:
 
 buildGoPackage rec {
   name = "bettercap-${version}";
-  version = "2.11";
+  version = "2.24";
 
   goPackagePath = "github.com/bettercap/bettercap";
 
@@ -10,11 +10,11 @@ buildGoPackage rec {
     owner = "bettercap";
     repo = "bettercap";
     rev = "v${version}";
-    sha256 = "08hd7hk0jllfhdiky1f5pfsvl1x0bkgv1p4z9qvsksdg9a7qjznw";
+    sha256 = "1f8bzxbcyf0bpyqj6hz4l8dp5xknnb537xy9y5skcznp03i44h55";
   };
 
   nativeBuildInputs = [ pkgconfig ];
-  buildInputs = [ libpcap libnfnetlink libnetfilter_queue ];
+  buildInputs = [ libpcap libusb1 libnfnetlink libnetfilter_queue ];
 
   goDeps = ./deps.nix;
 
diff --git a/pkgs/tools/security/bettercap/deps.nix b/pkgs/tools/security/bettercap/deps.nix
index cbfe7c54dad9..c162105e6024 100644
--- a/pkgs/tools/security/bettercap/deps.nix
+++ b/pkgs/tools/security/bettercap/deps.nix
@@ -27,6 +27,15 @@
       sha256 = "1qd2qhjps26x4pin2614w732giy89p22b2qww4wg15zz5g2365nk";
     };
   }
+  {
+    goPackagePath  = "github.com/bettercap/recording";
+    fetch = {
+      type = "git";
+      url = "https://github.com/bettercap/recording";
+      rev =  "3ce1dcf032e391eb321311b34cdf31c6fc9523f5";
+      sha256 = "1arh12iz15anyrqr4q496lpd0gx5nf2cwyr5rv17rawqqz8ydg23";
+    };
+  }
   {
     goPackagePath  = "github.com/chifflier/nfqueue-go";
     fetch = {
@@ -144,6 +153,15 @@
       sha256 = "04pv1rwpfq3ip3vn0yfixxczcnv56w1l0z8bp4fjscw1bfqbb4pn";
     };
   }
+  {
+    goPackagePath  = "github.com/kr/binarydist";
+    fetch = {
+      type = "git";
+      url = "https://github.com/kr/binarydist";
+      rev =  "190e7de772656c6127fa8e55c6258ed1b7eabcee";
+      sha256 = "1mzzn3vaw4h990knz9wwr7gf8fwznv2claavslr7fhd5h0zyy9ga";
+    };
+  }
   {
     goPackagePath  = "github.com/malfunkt/iprange";
     fetch = {
@@ -261,4 +279,4 @@
       sha256 = "08rf2dl13hbnm3fq2cm0nnsspy9fhf922ln23cz5463cv7h62as4";
     };
   }
-]
\ No newline at end of file
+]
