From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] openssh: share ssh-keysign patch between variants
Date: Mon, 28 Dec 2026 23:21:35 +0000
Message-ID: <608718.patch.2042230c45e4@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718/commits/2042230c45e4e0904d30c2747521c406061c1c47
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228232135.9ZuLpCFG1sqWcHS1ZZ1Cm9AqRLu6V8q0McjC6FoQdZw@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/tools/networking/openssh/common.nix  |  6 ++++++
 pkgs/tools/networking/openssh/default.nix | 11 -----------
 2 files changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 44ae77e18814..07ab0540a25e 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -84,6 +84,12 @@ stdenv.mkDerivation (finalAttrs: {
 
     # See discussion in https://github.com/NixOS/nixpkgs/pull/16966
     ./dont_create_privsep_path.patch
+
+    # Use ssh-keysign from PATH
+    # ssh-keysign is used for host-based authentication, and is designed to be used
+    # as SUID-root program. OpenSSH defaults to referencing it from libexec, which
+    # cannot be made SUID in Nix.
+    ./ssh-keysign-8.5.patch
   ]
   ++ lib.optionals (lib.versions.majorMinor finalAttrs.version == "10.6") [
     # Fix the build with --without-openssl (linkOpenssl = false) in 10.6p2.
diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
index bafdfd6617da..1bb3b6733c17 100644
--- a/pkgs/tools/networking/openssh/default.nix
+++ b/pkgs/tools/networking/openssh/default.nix
@@ -12,13 +12,6 @@ in
     version = "10.7p2";
     hash = "sha256-FvkQB64LlzC6+qLV8uzwheA+gV0sQoPDJbS/uyDRJGA=";
 
-    extraPatches = [
-      # Use ssh-keysign from PATH
-      # ssh-keysign is used for host-based authentication, and is designed to be used
-      # as SUID-root program. OpenSSH defaults to referencing it from libexec, which
-      # cannot be made SUID in Nix.
-      ./ssh-keysign-8.5.patch
-    ];
     extraMeta = {
       maintainers = with lib.maintainers; [
         das_j
@@ -42,8 +35,6 @@ in
         hpnPatch = "${urlBase}/extra-patch-hpn";
       in
       [
-        ./ssh-keysign-8.5.patch
-
         # the blocklistd patch from FreeBSD ports is now required for HPN,
         # unless we apply this HPN glue patch
         (fetchpatch {
@@ -84,8 +75,6 @@ in
     extraDesc = " with GSSAPI support";
 
     extraPatches = [
-      ./ssh-keysign-8.5.patch
-
       (fetchpatch {
         name = "gssapi.patch";
         url = "https://salsa.debian.org/ssh-team/openssh-gssapi/raw/debian/1%2510.6p1-1/debian/patches/gssapi.patch";
