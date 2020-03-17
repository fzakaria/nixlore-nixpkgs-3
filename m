From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Revert "opensmtpd: apply patch for CVE-2020-7247.patch"
Date: Tue, 17 Mar 2020 12:12:21 +0000
Message-ID: <82775.patch.fe67f42e29b0@nixpkgs.nixlore.dev>
In-Reply-To: <82775@nixpkgs.nixlore.dev>
References: <82775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82775/commits/fe67f42e29b0d9c4f55f1461e1a7ac54cee4dfd9
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f5c74e62dc87f3c73905437517453e2a63089d9a.

Already included in the opensmtpd version.
---
 pkgs/servers/mail/opensmtpd/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/servers/mail/opensmtpd/default.nix b/pkgs/servers/mail/opensmtpd/default.nix
index f645a28dc64d..76b247cfd841 100644
--- a/pkgs/servers/mail/opensmtpd/default.nix
+++ b/pkgs/servers/mail/opensmtpd/default.nix
@@ -16,11 +16,6 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./proc_path.diff # TODO: upstream to OpenSMTPD, see https://github.com/NixOS/nixpkgs/issues/54045
-    (fetchurl {
-      name = "CVE-2020-7247.patch";
-      url = "https://github.com/OpenSMTPD/OpenSMTPD/commit/d2688c097e0ff53037c7403e09426771876a3907.patch";
-      sha256 = "1mr5zb7mgpapf80xrcjvvzinzyiqcd3i0z4jwj11wl3zrfq5kwwn";
-    })
   ];
 
   # See https://github.com/OpenSMTPD/OpenSMTPD/issues/885 for the `sh bootstrap`
