From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dovecot: apply patch for CVE-2019-11500
Date: Wed, 28 Aug 2019 16:24:05 +0000
Message-ID: <67639.patch.f525dc445b21@nixpkgs.nixlore.dev>
In-Reply-To: <67639@nixpkgs.nixlore.dev>
References: <67639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67639/commits/f525dc445b2197e7c9d05d2cf53477182c696058
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/dovecot/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
index abac4305f7fa..53df2349fae5 100644
--- a/pkgs/servers/mail/dovecot/default.nix
+++ b/pkgs/servers/mail/dovecot/default.nix
@@ -55,6 +55,18 @@ stdenv.mkDerivation rec {
       sha256 = "1di6adkd8f6gjkpf8aiqxzwvscsq188qqah6b7r23q9j3zlv47mv";
     })
 
+    (fetchpatch {
+      name = "CVE-2019-11500-1.patch";
+      url = https://github.com/dovecot/core/commit/85fcb895ca7f0bcb8ee72047fe0e1e78532ff90b.patch;
+      sha256 = "0cn0sk5giaf2z26zp53cj9h0xcbj347ad6zgp2k377fphn9yjcc5";
+    })
+
+    (fetchpatch {
+      name = "CVE-2019-11500-2.patch";
+      url = https://github.com/dovecot/core/commit/f904cbdfec25582bc5e2a7435bf82ff769f2526a.patch;
+      sha256 = "1dcp8axbpcib837n2x54xxylyglbh2zh9bf0y3vpvmapya162s1a";
+    })
+
   ];
 
   configureFlags = [
