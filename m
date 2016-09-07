From: "David Grayson" <davidegrayson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] pkgs/stdenv/linux/default.nix: Restore an old comment about allowedRequisites that I did not write.
Date: Wed, 07 Sep 2016 06:24:24 +0000
Message-ID: <18386.patch.bffcb658ea57@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386/commits/bffcb658ea57e60038cf934e957be5f204388164
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index dc8cf68e0e3f..674e026880f6 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -284,6 +284,14 @@ rec {
       shellPackage = stage4.pkgs.bash;
     };
 
+    /* outputs TODO
+    allowedRequisites = with stage4.pkgs;
+      [ gzip bzip2 xz bash binutils coreutils diffutils findutils gawk
+        glibc gnumake gnused gnutar gnugrep gnupatch patchelf attr acl
+        paxctl zlib pcre linuxHeaders ed gcc gcc.cc libsigsegv
+      ];
+      */
+
     overrides = lib.overrideNativeDrvs [
       "attr" "acl" "bash" "binutils" "bzip2" "coreutils" "diffutils"
       "findutils" "gawk" "gcc" "glibc" "gnugrep" "gnumake" "gnused"
