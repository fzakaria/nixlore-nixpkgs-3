From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhash: fix install name on Darwin
Date: Thu, 24 Dec 2026 22:58:15 +0000
Message-ID: <607075.patch.f1dbfbf066f2@nixpkgs.nixlore.dev>
In-Reply-To: <607075@nixpkgs.nixlore.dev>
References: <607075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607075/commits/f1dbfbf066f2a30812a4362523dda8b0db365ac0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin was broken by https://github.com/NixOS/nixpkgs/pull/602530. RHash
changed the way it sets the Darwin install name in https://github.com/rhash/RHash/pull/285,
but it results in an invalid install name. Cherry pick
https://github.com/rhash/RHash/pull/340 to fix.

(cherry picked from commit 034e0dcb779a52b58a16930d81181740bd339835)
---
 .../rh/rhash/fix-darwin-install-name.patch    | 22 +++++++++++++++++++
 pkgs/by-name/rh/rhash/package.nix             |  6 +++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/rh/rhash/fix-darwin-install-name.patch

diff --git a/pkgs/by-name/rh/rhash/fix-darwin-install-name.patch b/pkgs/by-name/rh/rhash/fix-darwin-install-name.patch
new file mode 100644
index 000000000000..1e8562fa2c68
--- /dev/null
+++ b/pkgs/by-name/rh/rhash/fix-darwin-install-name.patch
@@ -0,0 +1,22 @@
+From 690130ea063720512c720a9fc2c047111c3c5e60 Mon Sep 17 00:00:00 2001
+From: commitmaniac <201806046+commitmaniac@users.noreply.github.com>
+Date: Fri, 18 Dec 2026 18:10:00 -0500
+Subject: [PATCH] Correctly align install_name on macOS with Linux
+
+---
+ configure | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/configure b/configure
+index 93c180f2..626d9232 100755
+--- a/configure
++++ b/configure
+@@ -858,7 +858,7 @@ if win32; then
+   LIBRHASH_EXPORTS_SKIP="__NO_SKIP__"
+ elif darwin; then
+   LIBRHASH_SH_CFLAGS="-fpic"
+-  LIBRHASH_SH_LDFLAGS='-dynamiclib -Wl,-install_name,$(LIBRHASH_SO_MAJ)/$@'
++  LIBRHASH_SH_LDFLAGS="-dynamiclib -Wl,-install_name,${INSTALL_LIBDIR}/${LIBRHASH_SO_MAJ} -current_version ${RHASH_VERSION}"
+ else
+   LIBRHASH_SH_CFLAGS="-fPIC"
+   LIBRHASH_SH_LDFLAGS="-shared -Wl${SHARED_VSCRIPT},-soname,\$(LIBRHASH_SO_MAJ)"
diff --git a/pkgs/by-name/rh/rhash/package.nix b/pkgs/by-name/rh/rhash/package.nix
index 4b39a40113a3..bd2dea0d790c 100644
--- a/pkgs/by-name/rh/rhash/package.nix
+++ b/pkgs/by-name/rh/rhash/package.nix
@@ -18,6 +18,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-zTU5cPl6VCRP2cb9ZPQLb/Nm6UwKEuwTsZSIbKHm5yY=";
   };
 
+  patches = [
+    # Fix install name on Darwin.
+    # Can be dropped once https://github.com/rhash/RHash/pull/340 has been merged into a release.
+    ./fix-darwin-install-name.patch
+  ];
+
   nativeBuildInputs = [ which ];
   buildInputs = lib.optionals stdenv.hostPlatform.isFreeBSD [ gettext ];
 
