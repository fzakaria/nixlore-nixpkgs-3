From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Revert "opensmtpd: mark as insecure due to CVE-2020-8794 / #80978"
Date: Tue, 17 Mar 2020 12:12:20 +0000
Message-ID: <82775.patch.ce282f027ebe@nixpkgs.nixlore.dev>
In-Reply-To: <82775@nixpkgs.nixlore.dev>
References: <82775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82775/commits/ce282f027ebe9523140134523cbe33100da03a78
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4f69f2c9afc3e95edd72dfcb15ce1169adcf4450.

We backported the latest opensmtpd version.
---
 pkgs/servers/mail/opensmtpd/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/mail/opensmtpd/default.nix b/pkgs/servers/mail/opensmtpd/default.nix
index 6f3bbd71b91b..f645a28dc64d 100644
--- a/pkgs/servers/mail/opensmtpd/default.nix
+++ b/pkgs/servers/mail/opensmtpd/default.nix
@@ -63,7 +63,6 @@ stdenv.mkDerivation rec {
     license = licenses.isc;
     platforms = platforms.linux;
     maintainers = with maintainers; [ rickynils obadz ekleog ];
-    knownVulnerabilities = [ "CVE-2020-8794" ];
   };
   passthru.tests = {
     basic-functionality-and-dovecot-interaction = nixosTests.opensmtpd;
