From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nettle_3_4: init at 3.4.1
Date: Mon, 28 Oct 2019 04:32:23 +0000
Message-ID: <72138.patch.728fa9be4cfd@nixpkgs.nixlore.dev>
In-Reply-To: <72138@nixpkgs.nixlore.dev>
References: <72138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72138/commits/728fa9be4cfd71894ce420a2a7eb51203764163f
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nettle/3.4.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/libraries/nettle/3.4.nix

diff --git a/pkgs/development/libraries/nettle/3.4.nix b/pkgs/development/libraries/nettle/3.4.nix
new file mode 100644
index 000000000000..900451351c82
--- /dev/null
+++ b/pkgs/development/libraries/nettle/3.4.nix
@@ -0,0 +1,10 @@
+{ callPackage, fetchurl, ... } @ args:
+
+callPackage ./generic.nix (args // rec {
+  version = "3.4.1";
+
+  src = fetchurl {
+    url = "mirror://gnu/nettle/nettle-${version}.tar.gz";
+    sha256 = "1bcji95n1iz9p9vsgdgr26v6s7zhpsxfbjjwpqcihpfd6lawyhgr";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd6a4899729b..9570b0a60f38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12958,6 +12958,8 @@ in
 
   nettle = callPackage ../development/libraries/nettle { };
 
+  nettle_3_4 = callPackage ../development/libraries/nettle/3.4.nix { };
+
   newt = callPackage ../development/libraries/newt { };
 
   nghttp2 = callPackage ../development/libraries/nghttp2 { };
