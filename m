From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] glibc: add LOCALE_ARCHIVE to UNSECURE_ENVVARS
Date: Sun, 27 Dec 2026 00:44:57 +0000
Message-ID: <607833.patch.e439a764f2bf@nixpkgs.nixlore.dev>
In-Reply-To: <607833@nixpkgs.nixlore.dev>
References: <607833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607833/commits/e439a764f2bf7ca1004e9351f3d0df099f6f9893
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures the variable is cleared on setuid transition, as
secure_getenv does not work with NixOS's current wrapper implementation
in all cases.
---
 .../libraries/glibc/nix-locale-archive.patch        | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/libraries/glibc/nix-locale-archive.patch b/pkgs/development/libraries/glibc/nix-locale-archive.patch
index a5bfc2bef3db..04dceda73745 100644
--- a/pkgs/development/libraries/glibc/nix-locale-archive.patch
+++ b/pkgs/development/libraries/glibc/nix-locale-archive.patch
@@ -123,3 +123,16 @@ index 8d79a1b6d1..93118c52e3 100644
        if (fd == -1)
  	{
  	  /* Maybe the file does not yet exist? If we are opening
+diff --git a/sysdeps/generic/unsecvars.h b/sysdeps/generic/unsecvars.h
+index 33755179f3..9373f3c4fc 100644
+--- a/sysdeps/generic/unsecvars.h
++++ b/sysdeps/generic/unsecvars.h
+@@ -21,6 +21,8 @@
+   "LD_VERBOSE\0"							      \
+   "LD_WARN\0"								      \
+   "LOCALDOMAIN\0"							      \
++  "LOCALE_ARCHIVE\0"							      \
++  "LOCALE_ARCHIVE_2_27\0"						      \
+   "LOCPATH\0"								      \
+   "MALLOC_ARENA_MAX\0"							      \
+   "MALLOC_ARENA_TEST\0"							      \
