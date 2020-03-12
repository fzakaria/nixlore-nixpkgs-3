From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/opendkim: Set UMask default to 0002
Date: Thu, 12 Mar 2020 03:16:48 +0000
Message-ID: <82379.patch.385030b9ab56@nixpkgs.nixlore.dev>
In-Reply-To: <82379@nixpkgs.nixlore.dev>
References: <82379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82379/commits/385030b9ab56ce5cd346290a561fd0a57e285f07
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/opendkim.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
index 513bbe305fdc..d2a6792d6373 100644
--- a/nixos/modules/services/mail/opendkim.nix
+++ b/nixos/modules/services/mail/opendkim.nix
@@ -108,6 +108,8 @@ in {
       Background = false;
       Syslog = true;
 
+      UMask = mkDefault "0002";
+
       # Set this to null so we don't have to check for this key existing below
       KeyTable = mkOptionDefault null;
 
