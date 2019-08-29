From: "Daniel Frank" <git@danielfrank.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] dovecot: remove cve patches, as the latest released version includes them all
Date: Thu, 29 Aug 2019 15:05:10 +0000
Message-ID: <67698.patch.c246d3e9e0f5@nixpkgs.nixlore.dev>
In-Reply-To: <67698@nixpkgs.nixlore.dev>
References: <67698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67698/commits/c246d3e9e0f5a31d63b0be0bc9a836f0b6e4baf9
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/dovecot/default.nix | 24 ------------------------
 1 file changed, 24 deletions(-)

diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
index 2e0357eb62fe..bcec3a535847 100644
--- a/pkgs/servers/mail/dovecot/default.nix
+++ b/pkgs/servers/mail/dovecot/default.nix
@@ -43,30 +43,6 @@ stdenv.mkDerivation rec {
     # so we can symlink plugins from several packages there.
     # The symlinking needs to be done in NixOS.
     ./2.2.x-module_dir.patch
-
-    (fetchpatch {
-      name = "CVE-2019-11494.patch";
-      url = https://github.com/dovecot/core/commit/f79745dae4a9a5fca33320e03a4fc9064b88d01e.patch;
-      sha256 = "0qyhcw8xsnjhk7s29mhsqa46m28r2bcjz7bxbjr48d7wl9r3v3fm";
-    })
-    (fetchpatch {
-      name = "CVE-2019-11499.patch";
-      url = https://github.com/dovecot/core/commit/e9d60648abb9bbceff89882a5309cb9532e702e9.patch;
-      sha256 = "1di6adkd8f6gjkpf8aiqxzwvscsq188qqah6b7r23q9j3zlv47mv";
-    })
-
-    (fetchpatch {
-      name = "CVE-2019-11500-1.patch";
-      url = https://github.com/dovecot/core/commit/85fcb895ca7f0bcb8ee72047fe0e1e78532ff90b.patch;
-      sha256 = "0cn0sk5giaf2z26zp53cj9h0xcbj347ad6zgp2k377fphn9yjcc5";
-    })
-
-    (fetchpatch {
-      name = "CVE-2019-11500-2.patch";
-      url = https://github.com/dovecot/core/commit/f904cbdfec25582bc5e2a7435bf82ff769f2526a.patch;
-      sha256 = "1dcp8axbpcib837n2x54xxylyglbh2zh9bf0y3vpvmapya162s1a";
-    })
-
   ];
 
   configureFlags = [
