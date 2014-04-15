From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/40] Make syslinux deterministic.
Date: Tue, 15 Apr 2014 14:02:43 +0000
Message-ID: <2281.patch.e8ee36a84668@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/e8ee36a84668f1b1ed2c612ca6c58caa4acc406a
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/syslinux/default.nix             | 2 +-
 pkgs/os-specific/linux/syslinux/no-date-in-banner.patch | 9 +++++++++
 2 files changed, 10 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/linux/syslinux/no-date-in-banner.patch

diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
index 734613c44ac8..0c82ddda455a 100644
--- a/pkgs/os-specific/linux/syslinux/default.nix
+++ b/pkgs/os-specific/linux/syslinux/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     sha256 = "0y2ld2s64s6vc5pf8rj36w71rq2cfax3c1iafp0w1qbjpxy1p8xg";
   };
 
-  patches = [ ./perl-deps.patch ];
+  patches = [ ./perl-deps.patch ./no-date-in-banner.patch ];
 
   buildInputs = [ nasm perl libuuid ];
 
diff --git a/pkgs/os-specific/linux/syslinux/no-date-in-banner.patch b/pkgs/os-specific/linux/syslinux/no-date-in-banner.patch
new file mode 100644
index 000000000000..e139c8d734d1
--- /dev/null
+++ b/pkgs/os-specific/linux/syslinux/no-date-in-banner.patch
@@ -0,0 +1,9 @@
+diff -ur syslinux-4.07.orig/gen-id.sh syslinux-4.07/gen-id.sh
+--- syslinux-4.07.orig/gen-id.sh	2013-07-25 11:28:59.000000000 +0200
++++ syslinux-4.07/gen-id.sh	2014-04-14 16:00:37.000006164 +0200
+@@ -30,4 +30,5 @@
+ if test -z "$id"; then
+   id="$tim"
+ fi
++id="unknown"
+ echo "$id"
